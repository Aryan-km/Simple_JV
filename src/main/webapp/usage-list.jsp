<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.cloudtracker.model.UsageRecord" %>

<%
    List<UsageRecord> list =
        (List<UsageRecord>) request.getAttribute("usageList");
%>


<html>
<head>
    <title>Usage Records</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #000;
            min-height: 100vh;
            padding: 40px 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        h2 {
            color: rgba(255, 255, 255, 0.5);
            margin-bottom: 30px;
            font-size: 12px;
            text-align: center;
            font-weight: 400;
            letter-spacing: 3px;
            text-transform: uppercase;
            transition: all 0.3s ease;
            opacity: 0;
            animation: fadeInDown 0.6s ease forwards;
        }

        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        h2:hover {
            color: rgba(255, 255, 255, 0.9);
            letter-spacing: 5px;
        }

        .table-wrapper {
            background: rgba(0, 0, 0, 0.8);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 4px;
            overflow: hidden;
            margin-bottom: 30px;
            opacity: 0;
            animation: fadeInUp 0.8s ease 0.2s forwards;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            color: rgba(255, 255, 255, 0.6);
            font-size: 10px;
            font-weight: 500;
            letter-spacing: 2px;
            text-transform: uppercase;
            padding: 16px 25px;
            text-align: left;
            background: rgba(255, 255, 255, 0.05);
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }

        th:hover {
            color: rgba(255, 255, 255, 0.9);
            letter-spacing: 3px;
            background: rgba(255, 255, 255, 0.08);
        }

        td {
            color: rgba(255, 255, 255, 0.7);
            font-size: 13px;
            padding: 18px 25px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        tbody tr {
            transition: all 0.3s ease;
            opacity: 0;
            animation: fadeInRow 0.5s ease forwards;
        }

        tbody tr:nth-child(1) { animation-delay: 0.4s; }
        tbody tr:nth-child(2) { animation-delay: 0.5s; }
        tbody tr:nth-child(3) { animation-delay: 0.6s; }
        tbody tr:nth-child(4) { animation-delay: 0.7s; }
        tbody tr:nth-child(5) { animation-delay: 0.8s; }
        tbody tr:nth-child(6) { animation-delay: 0.9s; }
        tbody tr:nth-child(7) { animation-delay: 1s; }
        tbody tr:nth-child(8) { animation-delay: 1.1s; }
        tbody tr:nth-child(n+9) { animation-delay: 1.2s; }

        @keyframes fadeInRow {
            from {
                opacity: 0;
                transform: translateX(-20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        tbody tr:hover {
            background: rgba(255, 255, 255, 0.05);
            transform: translateX(5px);
        }

        tbody tr:hover td {
            color: rgba(255, 255, 255, 0.9);
        }

        tbody tr:hover td:first-child {
            letter-spacing: 1px;
        }

        /* Empty state */
        .empty-state {
            padding: 60px 20px;
            text-align: center;
            color: rgba(255, 255, 255, 0.4);
            font-size: 12px;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        /* Back button */
        .back-link {
            display: inline-block;
            color: rgba(255, 255, 255, 0.5);
            text-decoration: none;
            font-size: 12px;
            letter-spacing: 2px;
            text-transform: uppercase;
            padding: 12px 24px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 4px;
            background: rgba(255, 255, 255, 0.05);
            transition: all 0.3s ease;
            opacity: 0;
            animation: fadeIn 0.6s ease 1s forwards;
        }

        @keyframes fadeIn {
            to { opacity: 1; }
        }

        .back-link:hover {
            color: rgba(255, 255, 255, 0.9);
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(255, 255, 255, 0.4);
            transform: translateX(-3px);
        }

        /* Responsive */
        @media (max-width: 768px) {
            th, td {
                padding: 15px 12px;
                font-size: 11px;
            }

            th {
                font-size: 9px;
            }
        }
        .chart-container {
    position: relative;
    width: 100%;
    max-width: 700px;   /* control width */
    height: 300px;      /* control height */
    margin: 20px auto;
}

.chart-container canvas {
    width: 100% !important;
    height: 100% !important;
}

        
    </style>
</head>
<body>

<h2>Usage Cost Summary</h2>

<!-- Canvas MUST exist before JS uses it -->
 <div class="chart-container">
    <canvas id="usageChart"></canvas>
</div>

<script>
    console.log("📊 Chart logic starting...");

    // ===== SAFETY CHECK =====
    console.log("📦 usageList size (server):", "<%= list == null ? 0 : list.size() %>");

    const serviceMap = {}; // { serviceName: { total: number, count: number } }

<%
    if (list != null) {
        for (UsageRecord u : list) {
%>
    try {
        const service = "<%= u.getServiceName() %>";
        const cost = Number("<%= u.getTotalCost() %>");

        console.log("➡️ Record:", service, cost);

        if (!service || isNaN(cost)) {
            console.warn("⚠️ Invalid record skipped:", service, cost);
        } else {
            if (!serviceMap[service]) {
                serviceMap[service] = { total: 0, count: 0 };
            }
            serviceMap[service].total += cost;
            serviceMap[service].count += 1;
        }
    } catch (e) {
        console.error("❌ Error processing record:", e);
    }
<%
        }
    }
%>

    console.log("🗂 Aggregated serviceMap:", serviceMap);

    // ===== BUILD CHART DATA =====
    const labels = [];
    const costs = [];

    for (const service in serviceMap) {
        const avg =
            serviceMap[service].total / serviceMap[service].count;

        labels.push(service);
        costs.push(Number(avg.toFixed(2)));
    }

    console.log("🏷 Labels:", labels);
    console.log("💰 Costs:", costs);

    // ===== CHART INIT =====
    const canvas = document.getElementById("usageChart");

    if (!canvas) {
        console.error("❌ Canvas not found");
    } else if (labels.length === 0) {
        console.warn("⚠️ No data available for chart");
    } else {
        try {
            const ctx = canvas.getContext("2d");

            console.log("✅ Initializing Chart.js");

            new Chart(ctx, {
                type: "bar",
                data: {
                    labels,
                    datasets: [{
    label: "Average Cost (₹)",
    data: costs,
    backgroundColor: "rgba(255, 255, 255, 0.85)",
    borderColor: "#ffffff",
    borderWidth: 1,
    borderRadius: 6
}]

                },
                options: {
                    responsive: true,
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: v => "₹ " + v
                            }
                        }
                    }
                }
            });

            console.log("🎉 Chart rendered successfully");
        } catch (e) {
            console.error("🔥 Chart.js failed:", e);
        }
    }
</script>



<h2>All Usage Records</h2>

<table>
    <thead>
        <tr>
            <th>Provider</th>
            <th>Service</th>
            <th>Total Cost</th>
        </tr>
    </thead>
    <tbody>
<%
    if (list != null && !list.isEmpty()) {
        for (UsageRecord u : list) {
%>
        <tr>
            <td><%= u.getCloudProvider() %></td>
            <td><%= u.getServiceName() %></td>
            <td>₹ <%= u.getTotalCost() %></td>
        </tr>
<%
        }
    } else {
%>
        <tr>
            <td colspan="3" class="empty-state">
                No usage records found
            </td>
        </tr>
<%
    }
%>
    </tbody>
</table>

<a href="<%= request.getContextPath() %>/dashboard" class="back-link">
    Back to Dashboard
</a>

</body>
</html>
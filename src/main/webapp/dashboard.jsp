<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.cloudtracker.model.UsageRecord" %>

<html>
<head>
    <title>Dashboard</title>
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
            position: relative;
            overflow-x: hidden;
        }

        /* Animated background */
        body::before {
            content: '';
            position: fixed;
            width: 100%;
            height: 100%;
            top: 0;
            left: 0;
            background: 
                radial-gradient(circle at 20% 50%, rgba(255, 255, 255, 0.03) 0%, transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(255, 255, 255, 0.03) 0%, transparent 50%),
                radial-gradient(circle at 40% 20%, rgba(255, 255, 255, 0.02) 0%, transparent 50%);
            animation: pulse 8s ease-in-out infinite;
            z-index: 0;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        /* Floating lines */
        body::after {
            content: '';
            position: fixed;
            width: 200%;
            height: 200%;
            top: 0;
            left: 0;
            background: repeating-linear-gradient(
                0deg,
                transparent,
                transparent 100px,
                rgba(255, 255, 255, 0.02) 100px,
                rgba(255, 255, 255, 0.02) 101px
            );
            animation: moveLines 20s linear infinite;
            pointer-events: none;
            z-index: 0;
        }

        @keyframes moveLines {
            0% { transform: translateY(0); }
            100% { transform: translateY(100px); }
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        h2 {
            color: rgba(255, 255, 255, 0.4);
            margin-bottom: 30px;
            font-size: 14px;
            text-align: center;
            font-weight: 400;
            letter-spacing: 4px;
            text-transform: uppercase;
            opacity: 0;
            animation: fadeSlideDown 0.8s ease forwards;
            transition: all 0.4s ease;
        }

        h2:hover {
            color: rgba(255, 255, 255, 0.9);
            letter-spacing: 8px;
        }

        @keyframes fadeSlideDown {
            to {
                opacity: 1;
            }
        }

        /* Navigation Links */
        .nav-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 40px;
            opacity: 0;
            animation: fadeSlideDown 0.8s ease 0.2s forwards;
        }

        .nav-links a {
            color: rgba(255, 255, 255, 0.3);
            text-decoration: none;
            font-size: 11px;
            letter-spacing: 2px;
            text-transform: uppercase;
            padding: 10px 20px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 4px;
            background: rgba(255, 255, 255, 0.03);
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
        }

        .nav-links a::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.6s ease;
        }

        .nav-links a:hover::before {
            left: 100%;
        }

        .nav-links a:hover {
            color: #fff;
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(255, 255, 255, 0.3);
            letter-spacing: 3px;
            transform: translateY(-3px);
            box-shadow: 
                0 10px 30px rgba(255, 255, 255, 0.1),
                0 0 40px rgba(255, 255, 255, 0.05);
        }

        /* Divider */
        hr {
            border: none;
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            margin: 40px 0;
            opacity: 0;
            animation: fadeIn 0.8s ease 0.4s forwards;
        }

        @keyframes fadeIn {
            to { opacity: 1; }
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
    </style>
</head>
<body>

<div class="container">
    <h2>Cloud Usage Dashboard</h2>

    <div class="nav-links">
        <a href="add-usage.jsp">Add Usage</a>
        <a href="usage/list">View All Usage</a>
    </div>

    <hr>

    <h3>Usage Summary</h3>

    <div class="table-container">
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
    List<UsageRecord> usageList =
        (List<UsageRecord>) request.getAttribute("usageList");

    if (usageList != null && !usageList.isEmpty()) {
        for (UsageRecord u : usageList) {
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
                    <td colspan="3">
                        <div class="empty-state">
                            No usage records found
                        </div>
                    </td>
                </tr>
<%
    }
%>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Add Usage</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            position: relative;
            overflow: hidden;
        }

        /* Animated background particles */
        body::before {
            content: '';
            position: absolute;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 50%, rgba(255, 255, 255, 0.03) 0%, transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(255, 255, 255, 0.03) 0%, transparent 50%),
                radial-gradient(circle at 40% 20%, rgba(255, 255, 255, 0.02) 0%, transparent 50%);
            animation: pulse 8s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        /* Floating lines animation */
        body::after {
            content: '';
            position: absolute;
            width: 200%;
            height: 200%;
            background: repeating-linear-gradient(
                0deg,
                transparent,
                transparent 100px,
                rgba(255, 255, 255, 0.02) 100px,
                rgba(255, 255, 255, 0.02) 101px
            );
            animation: moveLines 20s linear infinite;
            pointer-events: none;
        }

        @keyframes moveLines {
            0% { transform: translateY(0); }
            100% { transform: translateY(100px); }
        }

        .container {
            background: rgba(18, 18, 18, 0.6);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.08);
            padding: 35px 40px;
            border-radius: 8px;
            max-width: 420px;
            width: 100%;
            position: relative;
            z-index: 1;
            opacity: 0;
            transform: scale(0.9);
            animation: containerAppear 0.8s cubic-bezier(0.34, 1.56, 0.64, 1) forwards;
        }

        @keyframes containerAppear {
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        .container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.5), transparent);
            animation: borderGlow 3s ease-in-out infinite;
        }

        @keyframes borderGlow {
            0%, 100% { opacity: 0.3; }
            50% { opacity: 1; }
        }

        h2 {
            color: rgba(255, 255, 255, 0.4);
            margin-bottom: 30px;
            font-size: 13px;
            text-align: center;
            font-weight: 400;
            letter-spacing: 3px;
            text-transform: uppercase;
            transition: all 0.4s ease;
        }

        .container:hover h2 {
            color: rgba(255, 255, 255, 0.9);
            letter-spacing: 5px;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        .input-group {
            position: relative;
            margin-bottom: 20px;
            opacity: 0;
            animation: inputSlide 0.6s ease forwards;
        }

        .input-group:nth-child(1) { animation-delay: 0.2s; }
        .input-group:nth-child(2) { animation-delay: 0.3s; }
        .input-group:nth-child(3) { animation-delay: 0.4s; }
        .input-group:nth-child(4) { animation-delay: 0.5s; }

        @keyframes inputSlide {
            to {
                opacity: 1;
            }
        }

        label {
            color: rgba(255, 255, 255, 0.3);
            font-weight: 400;
            margin-bottom: 8px;
            font-size: 10px;
            text-transform: uppercase;
            letter-spacing: 2px;
            display: block;
            transition: all 0.3s ease;
        }

        .input-group:hover label,
        .input-group:focus-within label {
            color: rgba(255, 255, 255, 0.8);
            letter-spacing: 3px;
            transform: translateX(5px);
        }

        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 4px;
            font-size: 14px;
            background: rgba(0, 0, 0, 0.4);
            color: rgba(255, 255, 255, 0.7);
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
        }

        input[type="text"]::placeholder,
        input[type="number"]::placeholder {
            color: rgba(255, 255, 255, 0.2);
        }

        input[type="text"]:focus,
        input[type="number"]:focus {
            outline: none;
            border-color: rgba(255, 255, 255, 0.4);
            background: rgba(255, 255, 255, 0.05);
            color: #fff;
            box-shadow: 
                0 0 0 1px rgba(255, 255, 255, 0.1),
                0 0 20px rgba(255, 255, 255, 0.1),
                inset 0 0 20px rgba(255, 255, 255, 0.02);
            transform: translateY(-2px);
        }

        input[type="text"]:hover,
        input[type="number"]:hover {
            border-color: rgba(255, 255, 255, 0.25);
            background: rgba(255, 255, 255, 0.03);
        }

        button[type="submit"] {
            padding: 14px 30px;
            background: rgba(255, 255, 255, 0.05);
            color: rgba(255, 255, 255, 0.5);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 4px;
            font-size: 11px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            margin-top: 15px;
            text-transform: uppercase;
            letter-spacing: 3px;
            position: relative;
            overflow: hidden;
            opacity: 0;
            animation: buttonAppear 0.6s ease 0.6s forwards;
        }

        @keyframes buttonAppear {
            to { opacity: 1; }
        }

        button[type="submit"]::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.6s ease;
        }

        button[type="submit"]:hover::before {
            left: 100%;
        }

        button[type="submit"]::after {
            content: '';
            position: absolute;
            inset: 0;
            border-radius: 4px;
            padding: 1px;
            background: linear-gradient(45deg, transparent, rgba(255, 255, 255, 0.5), transparent);
            -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
            -webkit-mask-composite: xor;
            mask-composite: exclude;
            opacity: 0;
            transition: opacity 0.4s ease;
        }

        button[type="submit"]:hover {
            background: rgba(255, 255, 255, 0.1);
            color: #fff;
            border-color: rgba(255, 255, 255, 0.3);
            transform: translateY(-3px);
            box-shadow: 
                0 10px 30px rgba(255, 255, 255, 0.1),
                0 0 40px rgba(255, 255, 255, 0.05);
            letter-spacing: 5px;
        }

        button[type="submit"]:hover::after {
            opacity: 1;
            animation: borderRotate 2s linear infinite;
        }

        @keyframes borderRotate {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        button[type="submit"]:active {
            transform: translateY(-1px);
            box-shadow: 
                0 5px 15px rgba(255, 255, 255, 0.1),
                0 0 20px rgba(255, 255, 255, 0.05);
        }

        a {
            display: inline-block;
            margin-top: 20px;
            color: rgba(255, 255, 255, 0.3);
            text-decoration: none;
            font-weight: 400;
            text-align: center;
            transition: all 0.4s ease;
            padding: 8px 15px;
            border-radius: 4px;
            font-size: 11px;
            letter-spacing: 2px;
            text-transform: uppercase;
            opacity: 0;
            animation: linkAppear 0.6s ease 0.7s forwards;
        }

        @keyframes linkAppear {
            to { opacity: 1; }
        }

        a:hover {
            color: #fff;
            background: rgba(255, 255, 255, 0.05);
            letter-spacing: 3px;
            transform: translateX(-3px);
            box-shadow: 0 0 20px rgba(255, 255, 255, 0.1);
        }

        a::before {
            content: '←';
            margin-right: 8px;
            transition: all 0.3s ease;
            display: inline-block;
        }

        a:hover::before {
            margin-right: 12px;
            animation: arrowBounce 0.6s ease infinite;
        }

        @keyframes arrowBounce {
            0%, 100% { transform: translateX(0); }
            50% { transform: translateX(-5px); }
        }

        /* Glitch effect on hover */
        @keyframes glitch {
            0% { transform: translate(0); }
            20% { transform: translate(-2px, 2px); }
            40% { transform: translate(-2px, -2px); }
            60% { transform: translate(2px, 2px); }
            80% { transform: translate(2px, -2px); }
            100% { transform: translate(0); }
        }

        /* Scanline effect */
        .container::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(
                to bottom,
                transparent 0%,
                rgba(255, 255, 255, 0.05) 50%,
                transparent 100%
            );
            pointer-events: none;
            animation: scanline 4s linear infinite;
        }

        @keyframes scanline {
            0% { transform: translateY(-100%); }
            100% { transform: translateY(100%); }
        }

        /* Input number spinner */
        input[type="number"]::-webkit-inner-spin-button,
        input[type="number"]::-webkit-outer-spin-button {
            opacity: 0.3;
            transition: opacity 0.3s ease;
        }

        input[type="number"]:hover::-webkit-inner-spin-button,
        input[type="number"]:hover::-webkit-outer-spin-button {
            opacity: 0.8;
        }

        /* Responsive */
        @media (max-width: 600px) {
            .container {
                padding: 30px 25px;
            }

            h2 {
                font-size: 12px;
            }

            input[type="text"],
            input[type="number"] {
                padding: 10px 12px;
                font-size: 13px;
            }

            button[type="submit"] {
                padding: 12px 25px;
                font-size: 10px;
            }
        }
        
    </style>
</head>
<body>

<div class="container">
    <h2>Add Cloud Usage</h2>

    <form method="post" action="usage/add">

        <div class="input-group">
            <label>Cloud Provider</label>
            <input type="text" name="provider" required>
        </div>

        <div class="input-group">
            <label>Service Name</label>
            <input type="text" name="service" required>
        </div>

        <div class="input-group">
            <label>Hours Used</label>
            <input type="number" step="0.1" name="hours" required>
        </div>

        <div class="input-group">
            <label>Cost per Hour</label>
            <input type="number" step="0.1" name="cost" required>
        </div>

        <button type="submit">Save Usage</button>
    </form>

    <a href="<%= request.getContextPath() %>/dashboard">Back to Dashboard</a>
</div>

</body>
</html>
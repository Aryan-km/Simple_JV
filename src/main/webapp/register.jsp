<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Login</title>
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
            padding: 45px 40px;
            border-radius: 8px;
            max-width: 400px;
            width: 100%;
            position: relative;
            z-index: 1;
            opacity: 0;
            transform: scale(0.9) rotateX(10deg);
            animation: containerAppear 1s cubic-bezier(0.34, 1.56, 0.64, 1) forwards;
        }

        @keyframes containerAppear {
            to {
                opacity: 1;
                transform: scale(1) rotateX(0deg);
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
                rgba(255, 255, 255, 0.03) 50%,
                transparent 100%
            );
            pointer-events: none;
            animation: scanline 4s linear infinite;
            border-radius: 8px;
        }

        @keyframes scanline {
            0% { transform: translateY(-100%); }
            100% { transform: translateY(100%); }
        }

        h2 {
            color: rgba(255, 255, 255, 0.4);
            margin-bottom: 35px;
            font-size: 13px;
            text-align: center;
            font-weight: 400;
            letter-spacing: 4px;
            text-transform: uppercase;
            transition: all 0.4s ease;
            opacity: 0;
            animation: fadeIn 0.8s ease 0.3s forwards;
            position: relative;
        }

        @keyframes fadeIn {
            to {
                opacity: 1;
            }
        }

        .container:hover h2 {
            color: rgba(255, 255, 255, 0.9);
            letter-spacing: 6px;
        }

        h2::after {
            content: '';
            display: block;
            width: 40px;
            height: 1px;
            background: rgba(255, 255, 255, 0.3);
            margin: 12px auto 0;
            transition: all 0.4s ease;
        }

        .container:hover h2::after {
            width: 80px;
            background: rgba(255, 255, 255, 0.6);
            box-shadow: 0 0 10px rgba(255, 255, 255, 0.3);
        }

        form {
            display: flex;
            flex-direction: column;
            position: relative;
            z-index: 10;
        }

        .input-group {
            position: relative;
            margin-bottom: 25px;
            opacity: 0;
            animation: inputSlide 0.6s ease forwards;
        }

        .input-group:nth-child(1) { animation-delay: 0.4s; }
        .input-group:nth-child(2) { animation-delay: 0.5s; }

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
        input[type="password"] {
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
        input[type="password"]::placeholder {
            color: rgba(255, 255, 255, 0.2);
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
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
        input[type="password"]:hover {
            border-color: rgba(255, 255, 255, 0.25);
            background: rgba(255, 255, 255, 0.03);
        }

        /* Password field special effect */
        input[type="password"]:focus {
            letter-spacing: 3px;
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
            margin-top: 10px;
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
            transform: translateY(-1px) scale(0.98);
            box-shadow: 
                0 5px 15px rgba(255, 255, 255, 0.1),
                0 0 20px rgba(255, 255, 255, 0.05);
        }

        /* Register section */
        p {
            text-align: center;
            margin-top: 30px;
            color: rgba(255, 255, 255, 0.3);
            font-size: 11px;
            letter-spacing: 1px;
            opacity: 0;
            animation: fadeIn 0.6s ease 0.7s forwards;
            position: relative;
            z-index: 10;
        }

        p::before {
            content: '';
            position: absolute;
            left: 50%;
            top: -15px;
            transform: translateX(-50%);
            width: 30px;
            height: 1px;
            background: rgba(255, 255, 255, 0.1);
            transition: all 0.4s ease;
        }

        p:hover::before {
            width: 60px;
            background: rgba(255, 255, 255, 0.3);
        }

        p a {
            color: rgba(255, 255, 255, 0.5);
            text-decoration: none;
            font-weight: 500;
            letter-spacing: 2px;
            transition: all 0.3s ease;
            padding: 5px 10px;
            border-radius: 3px;
            display: inline-block;
        }

        p a:hover {
            color: #fff;
            background: rgba(255, 255, 255, 0.1);
            letter-spacing: 3px;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 255, 255, 0.1);
        }

        /* Glitch effect on form hover */
        @keyframes glitch {
            0% { transform: translate(0); }
            20% { transform: translate(-1px, 1px); }
            40% { transform: translate(-1px, -1px); }
            60% { transform: translate(1px, 1px); }
            80% { transform: translate(1px, -1px); }
            100% { transform: translate(0); }
        }

        /* Cyberpunk corner accents */
        .container::before {
            content: '';
            position: absolute;
            top: -1px;
            left: -1px;
            width: 20px;
            height: 20px;
            border-top: 2px solid rgba(255, 255, 255, 0.3);
            border-left: 2px solid rgba(255, 255, 255, 0.3);
            opacity: 0;
            transition: all 0.4s ease;
        }

        .container:hover::before {
            opacity: 1;
            width: 30px;
            height: 30px;
        }

        /* Bottom right corner */
        .corner-accent {
            position: absolute;
            bottom: -1px;
            right: -1px;
            width: 20px;
            height: 20px;
            border-bottom: 2px solid rgba(255, 255, 255, 0.3);
            border-right: 2px solid rgba(255, 255, 255, 0.3);
            opacity: 0;
            transition: all 0.4s ease;
        }

        .container:hover .corner-accent {
            opacity: 1;
            width: 30px;
            height: 30px;
        }

        /* Responsive */
        @media (max-width: 600px) {
            .container {
                padding: 35px 25px;
            }

            h2 {
                font-size: 12px;
            }

            input[type="text"],
            input[type="password"] {
                padding: 10px 12px;
                font-size: 13px;
            }

            button[type="submit"] {
                padding: 12px 25px;
                font-size: 10px;
            }

            p {
                font-size: 10px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="corner-accent"></div>
    
    <h2>Register</h2>

    <form method="post" action="auth/register">
        <div class="input-group">
            <label>Username</label>
            <input type="text" name="username" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit">Register</button>
    </form>

    <p>Already have an account? <a href="login.jsp">Login</a></p>
</div>

</body>
</html>


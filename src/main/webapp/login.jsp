
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Login - CineBook</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background:
                linear-gradient(rgba(16, 16, 28, 0.75),
                                rgba(16, 16, 28, 0.85)),
                url("photos/bg.jpg");

            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;

            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .logo {
            text-align: center;
            color: #c084fc;
            font-size: 42px;
            font-weight: bold;
            margin-bottom: 25px;
            letter-spacing: 1px;
        }

        .container {
            background: #1b1b2d;
            padding: 35px;
            width: 100%;
            max-width: 400px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
        }

        h2 {
            text-align: center;
            color: #c084fc;
            margin-bottom: 25px;
        }

        input {
            width: 100%;
            padding: 13px;
            margin-bottom: 18px;
            background: #10101c;
            color: white;
            border: 1px solid #383850;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
        }

        input:focus {
            border-color: #c084fc;
        }

        input::placeholder {
            color: #a1a1aa;
        }

        button {
            width: 100%;
            padding: 13px;
            background: #7c3aed;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            margin-top: 5px;
        }

        button:hover {
            background: #6d28d9;
        }

        p {
            text-align: center;
            color: #d4d4d8;
            margin-top: 22px;
            font-size: 14px;
        }

        a {
            color: #c084fc;
            text-decoration: none;
            font-weight: bold;
        }

        a:hover {
            text-decoration: underline;
        }

        .error {
            color: #fecaca;
            background: #7f1d1d;
            text-align: center;
            padding: 11px;
            border-radius: 6px;
            margin-bottom: 18px;
            font-size: 14px;
        }

        .success {
            color: #bbf7d0;
            background: #14532d;
            text-align: center;
            padding: 11px;
            border-radius: 6px;
            margin-bottom: 18px;
            font-size: 14px;
        }
    </style>
</head>

<body>

    <div class="logo">CineBook</div>

    <div class="container">

        <h2>Login</h2>

        <%
            String error = request.getParameter("error");
            String success = request.getParameter("success");

            if ("empty".equals(error)) {
        %>
            <p class="error">
                Please enter email and password.
            </p>
        <%
            } else if ("invalid".equals(error)) {
        %>
            <p class="error">
                Invalid email or password!
            </p>
        <%
            }

            if ("registered".equals(success)) {
        %>
            <p class="success">
                Registration successful! Please login.
            </p>
        <%
            }
        %>

        <form action="login" method="post">

            <input type="email"
                   name="email"
                   placeholder="Enter your email"
                   required>

            <input type="password"
                   name="password"
                   placeholder="Enter your password"
                   required>

            <button type="submit">Login</button>

        </form>

        <p>
            Don't have an account?
            <a href="register.jsp">Register here</a>
        </p>

    </div>

</body>
</html>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"CUSTOMER".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Customer Dashboard - CineBook</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #10101c;
            color: white;
        }

        .navbar {
            background: #1b1b2d;
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            color: #c084fc;
            font-size: 25px;
            font-weight: bold;
        }

        .logout {
            background: #e11d48;
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 6px;
        }

        .container {
            padding: 60px 40px;
            text-align: center;
        }

        h1 {
            color: #c084fc;
        }

        .cards {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-top: 50px;
            flex-wrap: wrap;
        }

        .card {
            background: #1b1b2d;
            width: 250px;
            padding: 30px;
            border-radius: 12px;
            text-decoration: none;
            color: white;
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            background: #292943;
        }

        .card h2 {
            color: #c084fc;
        }

        .card p {
            color: #cbd5e1;
        }
        
    </style>
</head>

<body>

    <div class="navbar">
        <div class="logo">CineBook</div>
        <a href="logout" class="logout">Logout</a>
    </div>

    <div class="container">

        <h1>Welcome, <%= user.getName() %>!</h1>
        <p>Book your favourite movies and enjoy the experience.</p>

        <div class="cards">

            <a href="browseMovies" class="card">
                <h2>Browse Movies</h2>
                <p>Explore available movies and showtimes.</p>
            </a>

         	<a href="myBookings" class="card">
                <h2>My Bookings</h2>
                <p>View your ticket booking history.</p>
            </a>

        </div>

    </div>

</body>
</html>

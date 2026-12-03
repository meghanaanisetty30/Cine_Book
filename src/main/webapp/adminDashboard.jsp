
<%@ page import="com.model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CineBook - Admin Dashboard</title>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
    }

    body {
        background: #10101c;
        color: white;
        padding: 35px;
    }

    .container {
        max-width: 1100px;
        margin: auto;
    }

    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 40px;
        flex-wrap: wrap;
        gap: 15px;
    }

    h1 {
        color: #c084fc;
        margin-bottom: 8px;
    }

    .welcome {
        color: #aaa;
    }

    .logout-btn {
        background: #dc2626;
        color: white;
        padding: 11px 20px;
        border-radius: 6px;
        text-decoration: none;
    }

    .section-title {
        color: #c084fc;
        margin-bottom: 20px;
    }

    .dashboard-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 22px;
    }

    .dashboard-card {
        background: #1c1c2b;
        padding: 28px;
        border-radius: 12px;
        border: 1px solid #303044;
        transition: 0.3s;
    }

    .dashboard-card:hover {
        transform: translateY(-5px);
        border-color: #9333ea;
    }

    .dashboard-card h3 {
        color: #c084fc;
        margin-bottom: 12px;
    }

    .dashboard-card p {
        color: #aaa;
        margin-bottom: 22px;
        line-height: 1.5;
    }

    .manage-btn {
        display: inline-block;
        background: linear-gradient(90deg, #9333ea, #db2777);
        color: white;
        padding: 10px 18px;
        border-radius: 6px;
        text-decoration: none;
    }

    @media (max-width: 650px) {
        body {
            padding: 18px;
        }

        .dashboard-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

</head>

<body>

<div class="container">

    <div class="header">

        <div>
            <h1>CineBook Admin</h1>

            <p class="welcome">
                Welcome, <%= user.getName() %>!
                Manage your movie booking system here.
            </p>
        </div>

        <a href="logout" class="logout-btn">
            Logout
        </a>

    </div>

    <h2 class="section-title">Admin Dashboard</h2>

    <div class="dashboard-grid">

        <!-- Movie Management -->
        <div class="dashboard-card">

            <h3>Movie Management</h3>

            <p>
                Add new movies, view available movies,
                update movie details and delete movies.
            </p>

            <a href="movies" class="manage-btn">
                Manage Movies
            </a>

        </div>

        <!-- Theatre Management -->
        <div class="dashboard-card">

            <h3>Theatre Management</h3>

            <p>
                Add theatres, view theatre details,
                update information and manage theatres.
            </p>

            <a href="theatres" class="manage-btn">
                Manage Theatres
            </a>

        </div>

        <!-- Show Management -->
        <div class="dashboard-card">

            <h3>Show Management</h3>

            <p>
                Schedule movie shows, assign theatres,
                set show timings and ticket prices.
            </p>

            <a href="shows" class="manage-btn">
    			Show Management
			</a>
        </div>

        <!-- Booking Management -->
        <div class="dashboard-card">

            <h3>Booking Management</h3>

            <p>
                View customer bookings and monitor
                booking details.
            </p>

            <a href="adminBookings" class="manage-btn">
                Booking Management
            </a>

        </div>

    </div>

</div>

</body>
</html>

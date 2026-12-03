
<%@ page import="java.util.List" %>
<%@ page import="com.model.Booking" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    List<Booking> bookings =
        (List<Booking>) request.getAttribute("bookings");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Bookings - CineBook</title>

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

        .back-btn {
            background: #7c3aed;
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 6px;
        }

        .container {
            padding: 40px;
        }

        h1 {
            color: #c084fc;
            text-align: center;
            margin-bottom: 30px;
        }

        .table-container {
            overflow-x: auto;
            background: #1b1b2d;
            padding: 20px;
            border-radius: 12px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1100px;
        }

        th {
            background: #292943;
            color: #c084fc;
            padding: 15px;
            text-align: left;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #383850;
            color: #e2e8f0;
        }

        tr:hover {
            background: #292943;
        }

        .booked {
            color: #4ade80;
            font-weight: bold;
        }

        .cancelled {
            color: #fb7185;
            font-weight: bold;
        }

        .empty {
            text-align: center;
            padding: 30px;
            color: #cbd5e1;
        }
    </style>
</head>

<body>

    <div class="navbar">
        <div class="logo">CineBook Admin</div>
        <a href="adminDashboard" class="back-btn">Dashboard</a>
    </div>

    <div class="container">

        <h1>Customer Bookings</h1>

        <div class="table-container">

            <table>

                <tr>
                    <th>Booking ID</th>
                    <th>Customer</th>
                    <th>Email</th>
                    <th>Movie</th>
                    <th>Theatre</th>
                    <th>Location</th>
                    <th>Show Date</th>
                    <th>Show Time</th>
                    <th>Seat</th>
                    <th>Amount</th>
                    <th>Status</th>
                </tr>

                <%
                    if (bookings != null && !bookings.isEmpty()) {

                        for (Booking booking : bookings) {
                %>

                <tr>
                    <td><%= booking.getBookingId() %></td>
                    <td><%= booking.getCustomerName() %></td>
                    <td><%= booking.getCustomerEmail() %></td>
                    <td><%= booking.getMovieName() %></td>
                    <td><%= booking.getTheatreName() %></td>
                    <td><%= booking.getTheatreLocation() %></td>
                    <td><%= booking.getShowDate() %></td>
                    <td><%= booking.getShowTime() %></td>
                    <td><%= booking.getSeatNumber() %></td>
                    <td>₹<%= booking.getTotalAmount() %></td>

                    <td>
                        <% if ("BOOKED".equals(booking.getStatus())) { %>
                            <span class="booked">BOOKED</span>
                        <% } else { %>
                            <span class="cancelled">CANCELLED</span>
                        <% } %>
                    </td>
                </tr>

                <%
                        }
                    } else {
                %>

                <tr>
                    <td colspan="11" class="empty">
                        No bookings found.
                    </td>
                </tr>

                <%
                    }
                %>

            </table>

        </div>

    </div>

</body>
</html>

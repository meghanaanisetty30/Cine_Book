<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Booking" %>

<%
    List<Booking> bookings =
        (List<Booking>) request.getAttribute("bookings");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Bookings - CineBook</title>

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
        padding: 30px 15px;
    }

    .container {
        max-width: 1100px;
        margin: auto;
    }

    h1 {
        color: #f5c518;
        margin-bottom: 10px;
    }

    .subtitle {
        color: #aaa;
        margin-bottom: 30px;
    }

    .booking-card {
        background: #1d1d2e;
        border: 1px solid #33334a;
        padding: 22px;
        border-radius: 12px;
        margin-bottom: 20px;
    }

    .booking-card h2 {
        color: #f5c518;
        margin-bottom: 15px;
    }

    .details {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 14px;
    }

    .detail {
        color: #ccc;
        line-height: 1.6;
    }

    .detail strong {
        color: white;
    }

    .status {
        display: inline-block;
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: bold;
    }

    .booked {
        background: #14532d;
        color: #4ade80;
    }

    .cancelled {
        background: #7f1d1d;
        color: #fca5a5;
    }

    .cancel-btn {
        background: #dc2626;
        color: white;
        border: none;
        padding: 10px 18px;
        border-radius: 6px;
        cursor: pointer;
        margin-top: 20px;
        font-weight: bold;
    }

    .cancel-btn:hover {
        background: #b91c1c;
    }

    .empty {
        background: #1d1d2e;
        padding: 25px;
        border-radius: 10px;
        color: #ccc;
    }

    .success {
        color: #4ade80;
        margin-bottom: 20px;
    }

    .error {
        color: #f87171;
        margin-bottom: 20px;
    }

    .back-btn {
        display: inline-block;
        margin-top: 20px;
        color: #f5c518;
        text-decoration: none;
    }

    @media(max-width: 600px) {
        .details {
            grid-template-columns: 1fr;
        }
    }
</style>
</head>

<body>

<div class="container">

    <h1>My Bookings</h1>

    <p class="subtitle">
        View your movie ticket booking history.
    </p>

    <% if ("booked".equals(request.getParameter("success"))) { %>
        <p class="success">Your tickets have been booked successfully!</p>
    <% } %>

    <% if ("cancelled".equals(request.getParameter("success"))) { %>
        <p class="success">Your booking has been cancelled.</p>
    <% } %>

    <% if ("failed".equals(request.getParameter("error"))) { %>
        <p class="error">Unable to complete your request. Please try again.</p>
    <% } %>

    <% if (bookings != null && !bookings.isEmpty()) { %>

        <% for (Booking booking : bookings) { %>

            <div class="booking-card">

                <h2><%= booking.getMovieName() %></h2>

                <div class="details">

                    <div class="detail">
                        Theatre:
                        <strong><%= booking.getTheatreName() %></strong>
                    </div>

                    <div class="detail">
                        Location:
                        <strong><%= booking.getTheatreLocation() %></strong>
                    </div>

                    <div class="detail">
                        Show Date:
                        <strong><%= booking.getShowDate() %></strong>
                    </div>

                    <div class="detail">
                        Show Time:
                        <strong><%= booking.getShowTime() %></strong>
                    </div>

                    <div class="detail">
                        Seat Number:
                        <strong><%= booking.getSeatNumber() %></strong>
                    </div>

                    <div class="detail">
                        Booking ID:
                        <strong><%= booking.getBookingId() %></strong>
                    </div>

                    <div class="detail">
                        Booking Date:
                        <strong><%= booking.getBookingDate() %></strong>
                    </div>

                    <div class="detail">
                        Status:

                        <% if ("BOOKED".equals(booking.getStatus())) { %>

                            <span class="status booked">BOOKED</span>

                        <% } else { %>

                            <span class="status cancelled">CANCELLED</span>

                        <% } %>

                    </div>

                </div>

                <% if ("BOOKED".equals(booking.getStatus())) { %>

                    <form action="cancelBooking" method="post"
                          onsubmit="return confirm('Are you sure you want to cancel this ticket?');">

                        <input type="hidden" name="bookingId"
                               value="<%= booking.getBookingId() %>">

                        <button type="submit" class="cancel-btn">
                            Cancel Booking
                        </button>

                    </form>

                <% } %>

            </div>

        <% } %>

    <% } else { %>

        <div class="empty">
            You haven't booked any tickets yet.
        </div>

    <% } %>

    <a href="customerHome" class="back-btn">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>

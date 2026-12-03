
<%@ page import="java.util.List" %>
<%@ page import="com.model.Show" %>
<%@ page import="com.model.Movie" %>
<%@ page import="com.model.Theatre" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    Show show = (Show) request.getAttribute("show");
    Movie movie = (Movie) request.getAttribute("movie");
    Theatre theatre = (Theatre) request.getAttribute("theatre");

    List<String> selectedSeats =
        (List<String>) request.getAttribute("selectedSeats");

    Double totalAmount =
        (Double) request.getAttribute("totalAmount");

    if (show == null || movie == null || theatre == null ||
        selectedSeats == null || totalAmount == null) {
        response.sendRedirect("browseMovies");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking Review - CineBook</title>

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
        padding: 35px 15px;
    }

    .container {
        max-width: 650px;
        margin: auto;
    }

    h1 {
        color: #f5c518;
        text-align: center;
        margin-bottom: 30px;
    }

    .booking-card {
        background: #1d1d2e;
        padding: 30px;
        border-radius: 12px;
        border: 1px solid #33334a;
    }

    .booking-card h2 {
        color: #f5c518;
        margin-bottom: 20px;
    }

    .detail {
        display: flex;
        justify-content: space-between;
        gap: 15px;
        padding: 14px 0;
        border-bottom: 1px solid #38384b;
    }

    .detail span:first-child {
        color: #aaa;
    }

    .detail span:last-child {
        text-align: right;
        font-weight: bold;
    }

    .total {
        color: #4ade80;
        font-size: 21px;
    }

    .confirm-btn {
        display: block;
        width: 100%;
        padding: 14px;
        margin-top: 25px;
        background: #f5c518;
        color: #111;
        border: none;
        border-radius: 7px;
        font-weight: bold;
        font-size: 16px;
        cursor: pointer;
    }

    .confirm-btn:hover {
        background: #e0b400;
    }

    .back-btn {
        display: block;
        text-align: center;
        margin-top: 20px;
        color: #f5c518;
        text-decoration: none;
    }
</style>
</head>

<body>

<div class="container">

    <h1>Review Your Booking</h1>

    <div class="booking-card">

        <h2>Booking Summary</h2>

        <div class="detail">
            <span>Movie</span>
            <span><%= movie.getMovieName() %></span>
        </div>

        <div class="detail">
            <span>Theatre</span>
            <span><%= theatre.getTheatreName() %></span>
        </div>

        <div class="detail">
            <span>Location</span>
            <span><%= theatre.getLocation() %></span>
        </div>

        <div class="detail">
            <span>Show Date</span>
            <span><%= show.getShowDate() %></span>
        </div>

        <div class="detail">
            <span>Show Time</span>
            <span><%= show.getShowTime() %></span>
        </div>

        <div class="detail">
            <span>Selected Seats</span>
            <span><%= String.join(", ", selectedSeats) %></span>
        </div>

        <div class="detail">
            <span>Number of Tickets</span>
            <span><%= selectedSeats.size() %></span>
        </div>

        <div class="detail">
            <span>Price Per Ticket</span>
            <span>₹<%= show.getTicketPrice() %></span>
        </div>

        <div class="detail">
            <span>Total Amount</span>
            <span class="total">₹<%= String.format("%.2f", totalAmount) %></span>
        </div>

        <form action="confirmBooking" method="post">

            <input type="hidden" name="showId"
                   value="<%= show.getShowId() %>">

            <input type="hidden" name="seats"
                   value="<%= String.join(",", selectedSeats) %>">

            <button type="submit" class="confirm-btn">
                Confirm Booking
            </button>

        </form>

        <a href="selectSeats?showId=<%= show.getShowId() %>"
           class="back-btn">
            ← Back to Seat Selection
        </a>

    </div>

</div>

</body>
</html>

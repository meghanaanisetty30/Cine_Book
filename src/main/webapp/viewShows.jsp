
<%@ page import="java.util.List" %>
<%@ page import="com.model.Movie" %>
<%@ page import="com.model.Show" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    Movie movie = (Movie) request.getAttribute("movie");
    List<Show> shows = (List<Show>) request.getAttribute("shows");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Shows - CineBook</title>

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
        max-width: 1000px;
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

    .show-card {
        background: #1d1d2e;
        padding: 22px;
        margin-bottom: 18px;
        border-radius: 12px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 20px;
        flex-wrap: wrap;
        border: 1px solid #33334a;
    }

    .show-info h3 {
        color: #f5c518;
        margin-bottom: 12px;
    }

    .show-info p {
        color: #ccc;
        margin: 7px 0;
    }

    .price {
        color: #4ade80;
        font-weight: bold;
    }

    .select-btn {
        background: #f5c518;
        color: #111;
        text-decoration: none;
        padding: 12px 20px;
        border-radius: 7px;
        font-weight: bold;
    }

    .select-btn:hover {
        background: #e0b400;
    }

    .back-btn {
        display: inline-block;
        margin-top: 25px;
        color: #f5c518;
        text-decoration: none;
    }

    .empty {
        background: #1d1d2e;
        padding: 25px;
        border-radius: 10px;
        color: #ccc;
    }

    @media(max-width: 600px) {
        body {
            padding: 20px;
        }

        .show-card {
            align-items: flex-start;
            flex-direction: column;
        }
    }
</style>
</head>

<body>

<div class="container">

    <h1><%= movie.getMovieName() %></h1>

    <p class="subtitle">
        Available shows for this movie
    </p>

    <% if (shows != null && !shows.isEmpty()) { %>

        <% for (Show show : shows) { %>

            <div class="show-card">

                <div class="show-info">

                    <h3><%= show.getTheatreName() %></h3>

                    <p>
                        Date:
                        <%= show.getShowDate() %>
                    </p>

                    <p>
                        Time:
                        <%= show.getShowTime() %>
                    </p>

                    <p class="price">
                        Ticket Price: ₹<%= show.getTicketPrice() %>
                    </p>

                </div>

                <a href="selectSeats?showId=<%= show.getShowId() %>"
                   class="select-btn">
                    Select Seats
                </a>

            </div>

        <% } %>

    <% } else { %>

        <div class="empty">
            No shows are currently available for this movie.
        </div>

    <% } %>

    <a href="browseMovies" class="back-btn">
        ← Back to Movies
    </a>

</div>

</body>
</html>

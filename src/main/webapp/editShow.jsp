<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.model.Show" %>

<%
    Show show = (Show) request.getAttribute("show");

    if (show == null) {
        response.sendRedirect("shows");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Show - CineBook</title>

    <style>
        body {
            margin: 0;
            padding: 30px;
            font-family: Arial, sans-serif;
            background: #10101c;
            color: white;
        }

        .container {
            max-width: 550px;
            margin: 40px auto;
            background: #1b1b2d;
            padding: 30px;
            border-radius: 12px;
        }

        h1 {
            text-align: center;
            color: #c084fc;
        }

        label {
            display: block;
            margin-top: 18px;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 12px;
            box-sizing: border-box;
            background: #292943;
            color: white;
            border: 1px solid #44445f;
            border-radius: 6px;
        }

        button {
            margin-top: 25px;
            padding: 12px 25px;
            background: #9333ea;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            width: 100%;
        }

        button:hover {
            background: #7e22ce;
        }

        .back {
            display: block;
            margin-top: 20px;
            text-align: center;
            color: #c084fc;
            text-decoration: none;
        }
    </style>
</head>

<body>

    <div class="container">

        <h1>Edit Show</h1>

        <form action="updateShow" method="post">

            <input type="hidden" name="showId"
                   value="<%= show.getShowId() %>">

            <label>Movie ID</label>
            <input type="number" name="movieId"
                   value="<%= show.getMovieId() %>" required>

            <label>Theatre ID</label>
            <input type="number" name="theatreId"
                   value="<%= show.getTheatreId() %>" required>

            <label>Show Date</label>
            <input type="date" name="showDate"
                   value="<%= show.getShowDate() %>" required>

            <label>Show Time</label>
            <input type="time" name="showTime"
                   value="<%= show.getShowTime().toString().substring(0, 5) %>"
                   required>

            <label>Ticket Price</label>
            <input type="number" name="ticketPrice"
                   step="0.01" min="0.01"
                   value="<%= show.getTicketPrice() %>" required>

            <button type="submit">Update Show</button>

        </form>

        <a href="shows" class="back">Cancel</a>

    </div>

</body>
</html>

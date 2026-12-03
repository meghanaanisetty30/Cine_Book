
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Show" %>
<%@ page import="com.model.Movie" %>
<%@ page import="com.model.Theatre" %>

<%
    List<Show> shows = (List<Show>) request.getAttribute("shows");
    List<Movie> movies = (List<Movie>) request.getAttribute("movies");
    List<Theatre> theatres = (List<Theatre>) request.getAttribute("theatres");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Show Management - CineBook</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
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

        .back-btn:hover {
            background: #6d28d9;
        }

        .container {
            padding: 40px;
        }

        h1 {
            color: #c084fc;
            text-align: center;
            margin-bottom: 30px;
        }

        .card {
            background: #1b1b2d;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 30px;
        }

        .card h2 {
            color: #c084fc;
            margin-bottom: 25px;
            font-size: 22px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            margin-bottom: 8px;
            color: #d4d4d8;
            font-size: 14px;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 13px;
            border: 1px solid #383850;
            border-radius: 8px;
            background: #10101c;
            color: white;
            font-size: 14px;
            outline: none;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #c084fc;
        }

        .form-group select option {
            background: #1b1b2d;
            color: white;
        }

        input[type="date"]::-webkit-calendar-picker-indicator {
            filter: invert(1);
            cursor: pointer;
        }

        .submit-btn {
            margin-top: 25px;
            padding: 12px 22px;
            background: #7c3aed;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .submit-btn:hover {
            background: #6d28d9;
        }

        .message {
            padding: 13px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .success {
            background: #14532d;
            color: #bbf7d0;
        }

        .error {
            background: #7f1d1d;
            color: #fecaca;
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
            min-width: 850px;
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

        .action-btn {
            display: inline-block;
            padding: 8px 12px;
            border-radius: 6px;
            text-decoration: none;
            color: white;
            font-size: 13px;
            border: none;
            cursor: pointer;
        }

        .update-btn {
            background: #7c3aed;
        }

        .delete-btn {
            background: #dc2626;
        }

        .action-btn:hover {
            opacity: 0.8;
        }

        .delete-form {
            display: inline;
        }

        .empty {
            text-align: center;
            padding: 30px;
            color: #cbd5e1;
        }

        @media(max-width: 650px) {
            .form-grid {
                grid-template-columns: 1fr;
            }

            .container {
                padding: 20px;
            }

            .navbar {
                padding: 20px;
            }
        }
    </style>
</head>

<body>

    <!-- Navbar -->
    <div class="navbar">
        <div class="logo">CineBook Admin</div>

        <a href="adminDashboard" class="back-btn">
            Dashboard
        </a>
    </div>

    <div class="container">

        <h1>Show Management</h1>

        <!-- Add Show Section -->
        <div class="card">

            <h2>+ Add New Show</h2>

            <%
                String success = request.getParameter("success");
                String error = request.getParameter("error");

                if ("added".equals(success)) {
            %>
                <div class="message success">
                    Show added successfully!
                </div>
            <%
                } else if ("updated".equals(success)) {
            %>
                <div class="message success">
                    Show updated successfully!
                </div>
            <%
                } else if ("deleted".equals(success)) {
            %>
                <div class="message success">
                    Show deleted successfully!
                </div>
            <%
                }

                if ("failed".equals(error)) {
            %>
                <div class="message error">
                    Failed to add show!
                </div>
            <%
                } else if ("updateFailed".equals(error)) {
            %>
                <div class="message error">
                    Failed to update show!
                </div>
            <%
                } else if ("deleteFailed".equals(error)) {
            %>
                <div class="message error">
                    Failed to delete show!
                </div>
            <%
                }
            %>

            <form action="shows" method="post">

                <div class="form-grid">

                    <div class="form-group">
                        <label>Select Movie</label>

                        <select name="movieId" required>
                            <option value="">Select Movie</option>

                            <% if (movies != null) {
                                for (Movie movie : movies) { %>

                                    <option value="<%= movie.getMovieId() %>">
                                        <%= movie.getMovieName() %>
                                    </option>

                            <%  }
                               } %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Select Theatre</label>

                        <select name="theatreId" required>
                            <option value="">Select Theatre</option>

                            <% if (theatres != null) {
                                for (Theatre theatre : theatres) { %>

                                    <option value="<%= theatre.getTheatreId() %>">
                                        <%= theatre.getTheatreName() %>
                                    </option>

                            <%  }
                               } %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Show Date</label>

                        <input type="date"
                               name="showDate"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Show Time</label>

                        <input type="time"
                               name="showTime"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Ticket Price</label>

                        <input type="number"
                               name="ticketPrice"
                               step="0.01"
                               min="0.01"
                               placeholder="Enter ticket price"
                               required>
                    </div>

                </div>

                <button type="submit" class="submit-btn">
                    Add Show
                </button>

            </form>

        </div>

        <!-- All Shows Section -->
        <div class="card">

            <h2>All Shows</h2>

            <% if (shows != null && !shows.isEmpty()) { %>

                <div class="table-container">

                    <table>

                        <tr>
                            <th>Show ID</th>
                            <th>Movie Name</th>
                            <th>Theatre Name</th>
                            <th>Date</th>
                            <th>Time</th>
                            <th>Ticket Price</th>
                            <th>Actions</th>
                        </tr>

                        <% for (Show show : shows) { %>

                            <tr>

                                <td><%= show.getShowId() %></td>

                                <td><%= show.getMovieName() %></td>

                                <td><%= show.getTheatreName() %></td>

                                <td><%= show.getShowDate() %></td>

                                <td><%= show.getShowTime() %></td>

                                <td>₹<%= show.getTicketPrice() %></td>

                                <td>

                                    <a href="editShow?id=<%= show.getShowId() %>"
                                       class="action-btn update-btn">
                                        Edit
                                    </a>

                                    <form action="deleteShow"
                                          method="post"
                                          class="delete-form"
                                          onsubmit="return confirm('Are you sure you want to delete this show?');">

                                        <input type="hidden"
                                               name="showId"
                                               value="<%= show.getShowId() %>">

                                        <button type="submit"
                                                class="action-btn delete-btn">
                                            Delete
                                        </button>

                                    </form>

                                </td>

                            </tr>

                        <% } %>

                    </table>

                </div>

            <% } else { %>

                <div class="empty">
                    No shows available.
                </div>

            <% } %>

        </div>

    </div>

</body>
</html>

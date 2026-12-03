
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Movie" %>

<!DOCTYPE html>
<html>
<head>
    <title>Movie Management - CineBook</title>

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

        .form-group input {
            padding: 13px;
            border: 1px solid #383850;
            border-radius: 8px;
            background: #10101c;
            color: white;
            font-size: 14px;
            outline: none;
        }

        .form-group input:focus {
            border-color: #c084fc;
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
            min-width: 750px;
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

        .empty {
            text-align: center;
            padding: 30px;
            color: #cbd5e1;
        }

        .footer {
            text-align: center;
            color: #71717a;
            margin-top: 35px;
            font-size: 13px;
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

        <h1>Movie Management</h1>

        <!-- Add Movie Section -->
        <div class="card">

            <h2>+ Add New Movie</h2>

            <%
                String success = request.getParameter("success");
                String error = request.getParameter("error");

                if ("added".equals(success)) {
            %>
                <div class="message success">
                    Movie added successfully!
                </div>
            <%
                }

                if ("updated".equals(success)) {
            %>
                <div class="message success">
                    Movie updated successfully!
                </div>
            <%
                }

                if ("deleted".equals(success)) {
            %>
                <div class="message success">
                    Movie deleted successfully!
                </div>
            <%
                }

                if ("failed".equals(error) ||
                    "updateFailed".equals(error) ||
                    "deleteFailed".equals(error)) {
            %>
                <div class="message error">
                    Operation failed. Please try again.
                </div>
            <%
                }
            %>

            <form action="movies" method="post">

                <div class="form-grid">

                    <div class="form-group">
                        <label>Movie Name</label>
                        <input type="text" name="movieName"
                               placeholder="Enter movie name" required>
                    </div>

                    <div class="form-group">
                        <label>Genre</label>
                        <input type="text" name="genre"
                               placeholder="e.g. Action, Comedy" required>
                    </div>

                    <div class="form-group">
                        <label>Language</label>
                        <input type="text" name="language"
                               placeholder="e.g. Telugu, Hindi" required>
                    </div>

                    <div class="form-group">
                        <label>Duration (minutes)</label>
                        <input type="number" name="duration"
                               min="1" placeholder="e.g. 150" required>
                    </div>

                    <div class="form-group">
                        <label>Release Date</label>
                        <input type="date" name="releaseDate" required>
                    </div>

                </div>

                <button type="submit" class="submit-btn">
                    Add Movie
                </button>

            </form>

        </div>

        <!-- Available Movies Section -->
        <div class="card">

            <h2>Available Movies</h2>

            <%
                List<Movie> movies =
                    (List<Movie>) request.getAttribute("movies");

                if (movies != null && !movies.isEmpty()) {
            %>

            <div class="table-container">

                <table>

                    <tr>
                        <th>ID</th>
                        <th>Movie Name</th>
                        <th>Genre</th>
                        <th>Language</th>
                        <th>Duration</th>
                        <th>Release Date</th>
                        <th>Actions</th>
                    </tr>

                    <%
                        for (Movie movie : movies) {
                    %>

                    <tr>

                        <td><%= movie.getMovieId() %></td>

                        <td><%= movie.getMovieName() %></td>

                        <td><%= movie.getGenre() %></td>

                        <td><%= movie.getLanguage() %></td>

                        <td><%= movie.getDuration() %> min</td>

                        <td><%= movie.getReleaseDate() %></td>

                        <td>

                            <a href="editMovie?id=<%= movie.getMovieId() %>"
                               class="action-btn update-btn">
                                Edit
                            </a>

                            <form action="deleteMovie" method="post"
                                  style="display:inline;"
                                  onsubmit="return confirm('Are you sure you want to delete this movie?');">

                                <input type="hidden" name="movieId"
                                       value="<%= movie.getMovieId() %>">

                                <button type="submit"
                                        class="action-btn delete-btn">
                                    Delete
                                </button>

                            </form>

                        </td>

                    </tr>

                    <%
                        }
                    %>

                </table>

            </div>

            <%
                } else {
            %>

                <div class="empty">
                    No movies available. Add your first movie!
                </div>

            <%
                }
            %>

        </div>

        <div class="footer">
            &copy; 2026 CineBook | Movie Ticket Booking System
        </div>

    </div>

</body>
</html>

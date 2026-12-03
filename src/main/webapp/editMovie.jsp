<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.model.Movie" %>

<%
    Movie movie = (Movie) request.getAttribute("movie");

    if (movie == null) {
        response.sendRedirect("movies");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Movie | CineBook</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #10101c;
            color: white;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .edit-card {
            background: #1c1c2b;
            width: 100%;
            max-width: 600px;
            padding: 35px;
            border-radius: 15px;
            border: 1px solid #303044;
        }

        h2 {
            color: #d8b4fe;
            margin-bottom: 25px;
            text-align: center;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #d4d4d8;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 13px;
            background: #11111d;
            border: 1px solid #3f3f55;
            border-radius: 8px;
            color: white;
            outline: none;
        }

        input:focus {
            border-color: #a855f7;
        }

        input[type="date"]::-webkit-calendar-picker-indicator {
            filter: invert(1);
            cursor: pointer;
        }

        .buttons {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        button, .cancel-btn {
            flex: 1;
            padding: 13px;
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: bold;
            font-size: 14px;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
        }

        .update-btn {
            background: linear-gradient(135deg, #9333ea, #db2777);
        }

        .cancel-btn {
            background: #3f3f55;
        }

        button:hover, .cancel-btn:hover {
            opacity: 0.85;
        }
    </style>
</head>

<body>

    <div class="edit-card">

        <h2>Edit Movie Details</h2>

        <form action="updateMovie" method="post">

            <input type="hidden" name="action" value="update">

            <input type="hidden" name="movieId"
                   value="<%= movie.getMovieId() %>">

            <div class="form-group">
                <label>Movie Name</label>
                <input type="text" name="movieName"
                       value="<%= movie.getMovieName() %>" required>
            </div>

            <div class="form-group">
                <label>Genre</label>
                <input type="text" name="genre"
                       value="<%= movie.getGenre() %>" required>
            </div>

            <div class="form-group">
                <label>Language</label>
                <input type="text" name="language"
                       value="<%= movie.getLanguage() %>" required>
            </div>

            <div class="form-group">
                <label>Duration (minutes)</label>
                <input type="number" name="duration"
                       value="<%= movie.getDuration() %>"
                       min="1" required>
            </div>

            <div class="form-group">
                <label>Release Date</label>
                <input type="date" name="releaseDate"
                       value="<%= movie.getReleaseDate() %>" required>
            </div>

            <div class="buttons">

                <button type="submit" class="update-btn">
                    Update Movie
                </button>

                <a href="movies" class="cancel-btn">
                    Cancel
                </a>

            </div>

        </form>

    </div>

</body>
</html>

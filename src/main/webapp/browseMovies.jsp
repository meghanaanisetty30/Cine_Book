
<%@ page import="java.util.List" %>
<%@ page import="com.model.Movie" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    List<Movie> movies = (List<Movie>) request.getAttribute("movies");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Browse Movies - CineBook</title>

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

        .back {
            color: #c084fc;
            text-decoration: none;
        }

        .container {
            max-width: 1200px;
            margin: auto;
            padding: 40px 25px;
        }

        h1 {
            text-align: center;
            color: #c084fc;
            margin-bottom: 35px;
        }

        .movie-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
        }

        .movie-card {
            background: #1b1b2d;
            padding: 25px;
            border-radius: 12px;
            border: 1px solid #33334d;
            transition: 0.3s;
        }

        .movie-card:hover {
            transform: translateY(-5px);
            border-color: #c084fc;
        }

        .movie-card h2 {
            color: #c084fc;
            margin-top: 0;
        }

        .movie-card p {
            color: #cbd5e1;
            margin: 12px 0;
        }

        .book-btn {
            display: inline-block;
            margin-top: 15px;
            padding: 11px 20px;
            background: #9333ea;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }

        .book-btn:hover {
            background: #7e22ce;
        }

        .empty {
            text-align: center;
            color: #cbd5e1;
            grid-column: 1 / -1;
        }
    </style>
</head>

<body>

    <div class="navbar">
        <div class="logo">CineBook</div>
        <a href="customerHome" class="back">Back to Dashboard</a>
    </div>

    <div class="container">

        <h1>Explore Movies</h1>

        <div class="movie-grid">

            <% if (movies != null && !movies.isEmpty()) {
                for (Movie movie : movies) { %>

                    <div class="movie-card">

                        <h2><%= movie.getMovieName() %></h2>

                        <p><strong>Genre:</strong>
                            <%= movie.getGenre() %>
                        </p>

                        <p><strong>Language:</strong>
                            <%= movie.getLanguage() %>
                        </p>

                        <p><strong>Duration:</strong>
                            <%= movie.getDuration() %> minutes
                        </p>

                        <p><strong>Release Date:</strong>
                            <%= movie.getReleaseDate() %>
                        </p>

                        <a href="viewShows?movieId=<%= movie.getMovieId() %>"
                           class="book-btn">
                            Book Tickets
                        </a>

                    </div>

            <%  }
               } else { %>

                <h3 class="empty">No movies available right now.</h3>

            <% } %>

        </div>

    </div>

</body>
</html>

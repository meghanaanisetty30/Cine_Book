
package com.servlet;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import com.dao.MovieDAO;
import com.dao.impl.MovieDAOImpl;
import com.model.Movie;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/movies")
public class MovieServlet extends HttpServlet {

    private MovieDAO movieDAO = new MovieDAOImpl();

    // Display all movies
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("edit".equals(action)) {

            int movieId = Integer.parseInt(
                    request.getParameter("id"));

            Movie movie = movieDAO.getMovieById(movieId);

            request.setAttribute("movie", movie);

            request.getRequestDispatcher("editMovie.jsp")
                   .forward(request, response);

        } else {

            List<Movie> movies = movieDAO.getAllMovies();

            request.setAttribute("movies", movies);

            request.getRequestDispatcher("movies.jsp")
                   .forward(request, response);
        }
    }

    // Add, update or delete movies
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {

            int movieId = Integer.parseInt(
                    request.getParameter("movieId"));

            boolean result = movieDAO.deleteMovie(movieId);

            if (result) {
                response.sendRedirect("movies?success=deleted");
            } else {
                response.sendRedirect("movies?error=deleteFailed");
            }

        } else if ("update".equals(action)) {

            int movieId = Integer.parseInt(
                    request.getParameter("movieId"));

            Movie movie = new Movie();

            movie.setMovieId(movieId);
            movie.setMovieName(request.getParameter("movieName"));
            movie.setGenre(request.getParameter("genre"));
            movie.setLanguage(request.getParameter("language"));
            movie.setDuration(Integer.parseInt(
                    request.getParameter("duration")));
            movie.setReleaseDate(Date.valueOf(
                    request.getParameter("releaseDate")));

            boolean result = movieDAO.updateMovie(movie);

            if (result) {
                response.sendRedirect("movies?success=updated");
            } else {
                response.sendRedirect("movies?error=updateFailed");
            }

        } else {

            String movieName = request.getParameter("movieName");
            String genre = request.getParameter("genre");
            String language = request.getParameter("language");
            int duration = Integer.parseInt(
                    request.getParameter("duration"));
            Date releaseDate = Date.valueOf(
                    request.getParameter("releaseDate"));

            Movie movie = new Movie();

            movie.setMovieName(movieName);
            movie.setGenre(genre);
            movie.setLanguage(language);
            movie.setDuration(duration);
            movie.setReleaseDate(releaseDate);

            boolean result = movieDAO.addMovie(movie);

            if (result) {
                response.sendRedirect("movies?success=added");
            } else {
                response.sendRedirect("movies?error=failed");
            }
        }
    }
}

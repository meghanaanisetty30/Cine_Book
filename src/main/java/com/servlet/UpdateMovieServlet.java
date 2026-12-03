
package com.servlet;

import java.io.IOException;
import java.sql.Date;

import com.dao.MovieDAO;
import com.dao.impl.MovieDAOImpl;
import com.model.Movie;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateMovie")
public class UpdateMovieServlet extends HttpServlet {

    private MovieDAO movieDAO = new MovieDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int movieId = Integer.parseInt(
                request.getParameter("movieId"));

        String movieName = request.getParameter("movieName");
        String genre = request.getParameter("genre");
        String language = request.getParameter("language");

        int duration = Integer.parseInt(
                request.getParameter("duration"));

        Date releaseDate = Date.valueOf(
                request.getParameter("releaseDate"));

        Movie movie = new Movie();

        movie.setMovieId(movieId);
        movie.setMovieName(movieName);
        movie.setGenre(genre);
        movie.setLanguage(language);
        movie.setDuration(duration);
        movie.setReleaseDate(releaseDate);

        boolean result = movieDAO.updateMovie(movie);

        if (result) {
            response.sendRedirect("movies?success=updated");
        } else {
            response.sendRedirect("movies?error=updateFailed");
        }
    }
}


package com.servlet;

import java.io.IOException;

import com.dao.MovieDAO;
import com.dao.impl.MovieDAOImpl;
import com.model.Movie;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/editMovie")
public class EditMovieServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private MovieDAO movieDAO = new MovieDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int movieId = Integer.parseInt(
                request.getParameter("id"));

        Movie movie = movieDAO.getMovieById(movieId);

        if (movie != null) {

            request.setAttribute("movie", movie);

            request.getRequestDispatcher("editMovie.jsp")
                   .forward(request, response);

        } else {

            response.sendRedirect("movies?error=notFound");
        }
    }
}

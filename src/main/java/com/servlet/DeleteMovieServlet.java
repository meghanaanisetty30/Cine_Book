
package com.servlet;

import java.io.IOException;

import com.dao.MovieDAO;
import com.dao.impl.MovieDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteMovie")
public class DeleteMovieServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private MovieDAO movieDAO = new MovieDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int movieId = Integer.parseInt(
                request.getParameter("movieId"));

        boolean result = movieDAO.deleteMovie(movieId);

        if (result) {
            response.sendRedirect("movies?success=deleted");
        } else {
            response.sendRedirect("movies?error=deleteFailed");
        }
    }
}

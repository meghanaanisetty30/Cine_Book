
package com.servlet;

import java.io.IOException;
import java.util.List;

import com.dao.MovieDAO;
import com.dao.impl.MovieDAOImpl;
import com.model.Movie;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/browseMovies")
public class BrowseMoviesServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Creating DAO object during declaration
    private MovieDAO movieDAO = new MovieDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        // Getting existing session
        HttpSession session = request.getSession(false);

        // Checking whether user is logged in
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Checking customer role
        User user = (User) session.getAttribute("user");

        if (!"CUSTOMER".equals(user.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        // Getting all movies
        List<Movie> movies = movieDAO.getAllMovies();

        // Setting movies in request
        request.setAttribute("movies", movies);

        // Forwarding to JSP
        request.getRequestDispatcher("browseMovies.jsp")
               .forward(request, response);
    }
}

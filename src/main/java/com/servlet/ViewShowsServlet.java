
package com.servlet;

import java.io.IOException;
import java.util.List;

import com.dao.MovieDAO;
import com.dao.ShowDAO;
import com.dao.impl.MovieDAOImpl;
import com.dao.impl.ShowDAOImpl;
import com.model.Movie;
import com.model.Show;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/viewShows")
public class ViewShowsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MovieDAO movieDAO = new MovieDAOImpl();
    private ShowDAO showDAO = new ShowDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (!"CUSTOMER".equals(user.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        try {
            int movieId = Integer.parseInt(request.getParameter("movieId"));

            Movie movie = movieDAO.getMovieById(movieId);

            if (movie == null) {
                response.sendRedirect("browseMovies");
                return;
            }

            List<Show> shows = showDAO.getShowsByMovieId(movieId);

            request.setAttribute("movie", movie);
            request.setAttribute("shows", shows);

            request.getRequestDispatcher("viewShows.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("browseMovies");
        }
    }
}

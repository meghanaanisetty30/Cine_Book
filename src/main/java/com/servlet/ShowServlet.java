
package com.servlet;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.util.List;

import com.dao.ShowDAO;
import com.dao.MovieDAO;
import com.dao.TheatreDAO;

import com.dao.impl.ShowDAOImpl;
import com.dao.impl.MovieDAOImpl;
import com.dao.impl.TheatreDAOImpl;

import com.model.Show;
import com.model.Movie;
import com.model.Theatre;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/shows")
public class ShowServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Creating DAO objects during declaration
    private ShowDAO showDAO = new ShowDAOImpl();
    private MovieDAO movieDAO = new MovieDAOImpl();
    private TheatreDAO theatreDAO = new TheatreDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        // Getting all shows
        List<Show> shows = showDAO.getAllShows();

        // Getting all movies
        List<Movie> movies = movieDAO.getAllMovies();

        // Getting all theatres
        List<Theatre> theatres = theatreDAO.getAllTheatres();

        // Setting attributes
        request.setAttribute("shows", shows);
        request.setAttribute("movies", movies);
        request.setAttribute("theatres", theatres);

        // Forwarding to JSP
        request.getRequestDispatcher("shows.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // Getting show details from form
        int movieId = Integer.parseInt(request.getParameter("movieId"));
        int theatreId = Integer.parseInt(request.getParameter("theatreId"));

        Date showDate = Date.valueOf(request.getParameter("showDate"));
        Time showTime = Time.valueOf(request.getParameter("showTime") + ":00");
        double ticketPrice = Double.parseDouble(
                request.getParameter("ticketPrice"));

        // Creating Show object
        Show show = new Show();

        show.setMovieId(movieId);
        show.setTheatreId(theatreId);
        show.setShowDate(showDate);
        show.setShowTime(showTime);
        show.setTicketPrice(ticketPrice);

        // Adding show
        boolean result = showDAO.addShow(show);

        if (result) {
            response.sendRedirect("shows?success=added");
        } else {
            response.sendRedirect("shows?error=failed");
        }
    }
}

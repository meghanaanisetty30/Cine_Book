
package com.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.dao.MovieDAO;
import com.dao.SeatDAO;
import com.dao.ShowDAO;
import com.dao.TheatreDAO;
import com.dao.impl.MovieDAOImpl;
import com.dao.impl.SeatDAOImpl;
import com.dao.impl.ShowDAOImpl;
import com.dao.impl.TheatreDAOImpl;
import com.model.Movie;
import com.model.Show;
import com.model.Theatre;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/bookingReview")
public class BookingReviewServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ShowDAO showDAO = new ShowDAOImpl();
    private MovieDAO movieDAO = new MovieDAOImpl();
    private TheatreDAO theatreDAO = new TheatreDAOImpl();
    private SeatDAO seatDAO = new SeatDAOImpl();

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
            int showId = Integer.parseInt(request.getParameter("showId"));

            String seatsParameter = request.getParameter("seats");

            if (seatsParameter == null || seatsParameter.isBlank()) {
                response.sendRedirect("browseMovies");
                return;
            }

            String[] seatArray = seatsParameter.split(",");
            List<String> selectedSeats = new ArrayList<>();

            for (String seat : seatArray) {

                seat = seat.trim().toUpperCase();

                if (!seat.matches("[A-E][1-8]") ||
                    selectedSeats.contains(seat)) {

                    response.sendRedirect("browseMovies");
                    return;
                }

                selectedSeats.add(seat);
            }

            Show show = showDAO.getShowById(showId);

            if (show == null) {
                response.sendRedirect("browseMovies");
                return;
            }

            List<String> bookedSeats = seatDAO.getBookedSeats(showId);

            for (String seat : selectedSeats) {

                if (bookedSeats.contains(seat)) {
                    response.sendRedirect("viewShows?movieId="
                                          + show.getMovieId()
                                          + "&error=seatUnavailable");
                    return;
                }
            }

            Movie movie = movieDAO.getMovieById(show.getMovieId());

            Theatre theatre =
                theatreDAO.getTheatreById(show.getTheatreId());

            if (movie == null || theatre == null) {
                response.sendRedirect("browseMovies");
                return;
            }

            double totalAmount =
                selectedSeats.size() * show.getTicketPrice();

            request.setAttribute("show", show);
            request.setAttribute("movie", movie);
            request.setAttribute("theatre", theatre);
            request.setAttribute("selectedSeats", selectedSeats);
            request.setAttribute("totalAmount", totalAmount);

            request.getRequestDispatcher("bookingReview.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("browseMovies");
        }
    }
}

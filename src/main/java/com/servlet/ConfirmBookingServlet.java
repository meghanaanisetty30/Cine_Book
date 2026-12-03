
package com.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import com.dao.BookingDAO;
import com.dao.SeatDAO;
import com.dao.ShowDAO;
import com.dao.impl.BookingDAOImpl;
import com.dao.impl.SeatDAOImpl;
import com.dao.impl.ShowDAOImpl;
import com.model.Booking;
import com.model.Show;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/confirmBooking")
public class ConfirmBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private BookingDAO bookingDAO = new BookingDAOImpl();
    private ShowDAO showDAO = new ShowDAOImpl();
    private SeatDAO seatDAO = new SeatDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request,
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
            Set<String> uniqueSeats = new HashSet<>();

            for (String seat : seatArray) {

                seat = seat.trim().toUpperCase();

                if (!seat.matches("[A-E][1-8]") ||
                    !uniqueSeats.add(seat)) {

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

            double totalAmount =
                selectedSeats.size() * show.getTicketPrice();

            List<Booking> bookings = new ArrayList<>();

            for (String seat : selectedSeats) {

                Booking booking = new Booking();

                booking.setUserId(user.getUserId());
                booking.setShowId(showId);
                booking.setSeatNumber(seat);
                booking.setTotalAmount(totalAmount);

                bookings.add(booking);
            }

            boolean success = bookingDAO.bookTickets(bookings);

            if (success) {

                response.sendRedirect("myBookings?success=booked");

            } else {

                response.sendRedirect("viewShows?movieId="
                                      + show.getMovieId()
                                      + "&error=bookingFailed");
            }

        } catch (NumberFormatException e) {

            response.sendRedirect("browseMovies");

        }
    }
}

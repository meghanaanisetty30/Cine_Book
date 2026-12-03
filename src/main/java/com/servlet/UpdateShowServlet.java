
package com.servlet;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

import com.dao.ShowDAO;
import com.dao.impl.ShowDAOImpl;
import com.model.Show;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateShow")
public class UpdateShowServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ShowDAO showDAO = new ShowDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // Getting show details from form
        int showId = Integer.parseInt(request.getParameter("showId"));
        int movieId = Integer.parseInt(request.getParameter("movieId"));
        int theatreId = Integer.parseInt(request.getParameter("theatreId"));

        Date showDate = Date.valueOf(request.getParameter("showDate"));
        Time showTime = Time.valueOf(request.getParameter("showTime") + ":00");

        double ticketPrice = Double.parseDouble(
                request.getParameter("ticketPrice"));

        // Creating Show object
        Show show = new Show();

        show.setShowId(showId);
        show.setMovieId(movieId);
        show.setTheatreId(theatreId);
        show.setShowDate(showDate);
        show.setShowTime(showTime);
        show.setTicketPrice(ticketPrice);

        // Updating show
        boolean result = showDAO.updateShow(show);

        if (result) {
            response.sendRedirect("shows?success=updated");
        } else {
            response.sendRedirect("shows?error=updateFailed");
        }
    }
}


package com.servlet;

import java.io.IOException;
import java.util.List;

import com.dao.SeatDAO;
import com.dao.ShowDAO;
import com.dao.impl.SeatDAOImpl;
import com.dao.impl.ShowDAOImpl;
import com.model.Show;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/selectSeats")
public class SelectSeatsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ShowDAO showDAO = new ShowDAOImpl();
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

            Show show = showDAO.getShowById(showId);

            if (show == null) {
                response.sendRedirect("browseMovies");
                return;
            }

            List<String> bookedSeats = seatDAO.getBookedSeats(showId);

            request.setAttribute("show", show);
            request.setAttribute("bookedSeats", bookedSeats);

            request.getRequestDispatcher("selectSeats.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("browseMovies");
        }
    }
}

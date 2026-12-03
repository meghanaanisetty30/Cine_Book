
package com.servlet;

import java.io.IOException;

import com.dao.BookingDAO;
import com.dao.impl.BookingDAOImpl;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cancelBooking")
public class CancelBookingServlet extends HttpServlet {

    private BookingDAO bookingDAO = new BookingDAOImpl();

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
            int bookingId = Integer.parseInt(
                request.getParameter("bookingId")
            );

            boolean cancelled = bookingDAO.cancelBooking(
                bookingId, user.getUserId()
            );

            if (cancelled) {
                response.sendRedirect("myBookings?success=cancelled");
            } else {
                response.sendRedirect("myBookings?error=failed");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("myBookings?error=failed");
        }
    }
}

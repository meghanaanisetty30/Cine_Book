
package com.servlet;

import java.io.IOException;

import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether the user is logged in
        if (session == null || session.getAttribute("user") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp");

            return;
        }

        User user = (User) session.getAttribute("user");

        // Check whether the logged-in user is an ADMIN
        if (!"ADMIN".equals(user.getRole())) {

            response.sendError(HttpServletResponse.SC_FORBIDDEN);

            return;
        }

        // Display Admin Dashboard
        request.getRequestDispatcher("adminDashboard.jsp")
               .forward(request, response);
    }
}

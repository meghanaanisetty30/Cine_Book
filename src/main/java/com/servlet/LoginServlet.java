
package com.servlet;

import java.io.IOException;

import com.dao.UserDAO;
import com.dao.impl.UserDAOImpl;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Creating DAO object during declaration
    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // Getting login details
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Checking empty fields
        if (email == null || password == null ||
            email.isBlank() || password.isBlank()) {

            response.sendRedirect("login.jsp?error=empty");
            return;
        }

        // Checking login credentials
        User user = userDAO.loginUser(email, password);

        if (user != null) {

            // Creating a new session
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // Redirecting based on user role
            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect("adminDashboard");
            } else {
                response.sendRedirect("customerHome");
            }

        } else {
            response.sendRedirect("login.jsp?error=invalid");
        }
    }
}

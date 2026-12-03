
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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // Getting form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Checking empty fields
        if (name == null || email == null || password == null ||
            name.isBlank() || email.isBlank() || password.isBlank()) {

            response.sendRedirect("register.jsp?error=empty");
            return;
        }

        // Checking whether email already exists
        if (userDAO.emailExists(email)) {

            response.sendRedirect("register.jsp?error=exists");
            return;
        }

        // Creating User object
        User user = new User();

        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);

        // Registering user
        boolean result = userDAO.registerUser(user);

        if (result) {
            response.sendRedirect("login.jsp?success=registered");
        } else {
            response.sendRedirect("register.jsp?error=failed");
        }
    }
}

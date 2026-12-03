
package com.servlet;

import java.io.IOException;

import com.model.User;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter(urlPatterns = {
    "/movies",
    "/editMovie",
    "/updateMovie",
    "/deleteMovie",
    "/theatres",
    "/editTheatre",
    "/updateTheatre",
    "/deleteTheatre",
    "/shows",
    "/editShow",
    "/updateShow",
    "/deleteShow"
})
public class AdminAuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
                         throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        // Getting the existing session
        HttpSession session = req.getSession(false);

        // Checking whether the user is logged in
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // Checking user role
        User user = (User) session.getAttribute("user");

        if (!"ADMIN".equals(user.getRole())) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        // Allowing Admin to access the requested servlet
        chain.doFilter(request, response);
    }
}

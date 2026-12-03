
package com.servlet;

import java.io.IOException;

import com.dao.ShowDAO;
import com.dao.impl.ShowDAOImpl;
import com.model.Show;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/editShow")
public class EditShowServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ShowDAO showDAO = new ShowDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        // Getting show ID
        int showId = Integer.parseInt(request.getParameter("id"));

        // Fetching show details
        Show show = showDAO.getShowById(showId);

        if (show != null) {

            request.setAttribute("show", show);

            request.getRequestDispatcher("editShow.jsp")
                   .forward(request, response);

        } else {

            response.sendRedirect("shows?error=notFound");
        }
    }
}

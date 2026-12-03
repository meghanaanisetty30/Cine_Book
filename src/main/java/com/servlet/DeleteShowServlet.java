
package com.servlet;

import java.io.IOException;

import com.dao.ShowDAO;
import com.dao.impl.ShowDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteShow")
public class DeleteShowServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ShowDAO showDAO = new ShowDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // Getting show ID
        int showId = Integer.parseInt(request.getParameter("showId"));

        // Deleting show
        boolean result = showDAO.deleteShow(showId);

        if (result) {
            response.sendRedirect("shows?success=deleted");
        } else {
            response.sendRedirect("shows?error=deleteFailed");
        }
    }
}

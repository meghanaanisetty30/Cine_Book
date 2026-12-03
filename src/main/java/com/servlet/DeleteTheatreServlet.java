
package com.servlet;

import java.io.IOException;

import com.dao.TheatreDAO;
import com.dao.impl.TheatreDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteTheatre")
public class DeleteTheatreServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private TheatreDAO theatreDAO = new TheatreDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int theatreId = Integer.parseInt(
                request.getParameter("theatreId"));

        boolean result = theatreDAO.deleteTheatre(theatreId);

        if (result) {
            response.sendRedirect("theatres?success=deleted");
        } else {
            response.sendRedirect("theatres?error=deleteFailed");
        }
    }
}

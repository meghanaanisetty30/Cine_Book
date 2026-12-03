
package com.servlet;

import java.io.IOException;

import com.dao.TheatreDAO;
import com.dao.impl.TheatreDAOImpl;
import com.model.Theatre;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateTheatre")
public class UpdateTheatreServlet extends HttpServlet {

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

        String theatreName = request.getParameter("theatreName");
        String location = request.getParameter("location");

        int totalSeats = Integer.parseInt(
                request.getParameter("totalSeats"));

        Theatre theatre = new Theatre();

        theatre.setTheatreId(theatreId);
        theatre.setTheatreName(theatreName);
        theatre.setLocation(location);
        theatre.setTotalSeats(totalSeats);

        boolean result = theatreDAO.updateTheatre(theatre);

        if (result) {
            response.sendRedirect("theatres?success=updated");
        } else {
            response.sendRedirect("theatres?error=updateFailed");
        }
    }
}

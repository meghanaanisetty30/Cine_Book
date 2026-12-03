
package com.servlet;

import java.io.IOException;
import java.util.List;

import com.dao.TheatreDAO;
import com.dao.impl.TheatreDAOImpl;
import com.model.Theatre;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/theatres")
public class TheatreServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private TheatreDAO theatreDAO = new TheatreDAOImpl();

    // Display all theatres
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Theatre> theatres = theatreDAO.getAllTheatres();

        request.setAttribute("theatres", theatres);

        request.getRequestDispatcher("theatres.jsp")
               .forward(request, response);
    }

    // Add a new theatre
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String theatreName = request.getParameter("theatreName");
        String location = request.getParameter("location");

        int totalSeats = Integer.parseInt(
                request.getParameter("totalSeats"));

        Theatre theatre = new Theatre();

        theatre.setTheatreName(theatreName);
        theatre.setLocation(location);
        theatre.setTotalSeats(totalSeats);

        boolean result = theatreDAO.addTheatre(theatre);

        if (result) {
            response.sendRedirect("theatres?success=added");
        } else {
            response.sendRedirect("theatres?error=failed");
        }
    }
}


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

@WebServlet("/editTheatre")
public class EditTheatreServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private TheatreDAO theatreDAO = new TheatreDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int theatreId = Integer.parseInt(
                request.getParameter("id"));

        Theatre theatre = theatreDAO.getTheatreById(theatreId);

        if (theatre != null) {

            request.setAttribute("theatre", theatre);

            request.getRequestDispatcher("editTheatre.jsp")
                   .forward(request, response);

        } else {

            response.sendRedirect("theatres?error=notFound");
        }
    }
}

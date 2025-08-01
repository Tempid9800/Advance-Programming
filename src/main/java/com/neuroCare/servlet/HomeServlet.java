package com.neuroCare.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.neuroCare.config.DatabaseConfig.DatabaseConnectionException;
import com.neuroCare.model.Testimonial;
import com.neuroCare.model.User;
import com.neuroCare.service.TestimonialService;
import com.neuroCare.service.UserService;

/**
 * Servlet implementation class IndexServlet
 */
@WebServlet({"/","/home"})
public class HomeServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public HomeServlet() {
		super();

	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		List<Testimonial> testimonials;
		try {
			testimonials = TestimonialService.getAllTestimonials();

		    for (Testimonial testimonial : testimonials) {
		        Integer userId = testimonial.getPatientId(); 
		        User user = UserService.getUserById(userId);

		        if (user != null) {
//		           
		            request.setAttribute("address", user.getAddress());
		            request.setAttribute("full_name", user.getFullName());
		            request.setAttribute("patientImage", user.getProfileImage());
		        }
		    }
		    System.out.print(testimonials);
		    request.setAttribute("testimonials", testimonials);

			// TODO Auto-generated method stub
			request.getRequestDispatcher("/WEB-INF/pages/index.jsp").forward(request, response);

		} catch (DatabaseConnectionException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	   	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}

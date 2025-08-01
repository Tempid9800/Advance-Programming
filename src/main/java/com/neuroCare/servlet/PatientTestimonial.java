package com.neuroCare.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Enumeration;

import com.neuroCare.config.DatabaseConfig.DatabaseConnectionException;
import com.neuroCare.model.Testimonial;
import com.neuroCare.model.User;
import com.neuroCare.service.TestimonialService;
import com.neuroCare.service.UserService;
import com.neuroCare.utility.CookieUtility;

/**
 * Servlet implementation class PatientTestimonial
 */
@WebServlet("/patient/testimonial")
public class PatientTestimonial extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public PatientTestimonial() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		HttpSession session = request.getSession(false);
		if (session == null) {
		    response.sendRedirect("login"); 
		    return;
		}


		if (session != null) {
		    Enumeration<String> attributeNames = session.getAttributeNames();

		    while (attributeNames.hasMoreElements()) {
		        String attributeName = attributeNames.nextElement();
		        Object attributeValue = session.getAttribute(attributeName);
		        System.out.println(attributeName + ": " + attributeValue);
		    }
		} 
		
		String user_id = String.valueOf(CookieUtility.getCookieValue(request,"user_id"));
			try {
				User user = UserService.getUserById(Integer.parseInt(user_id));
				request.setAttribute("first_name", user.getFirstName());
				request.setAttribute("last_name",user.getLastName());
				request.setAttribute("email",user.getEmail());
				request.setAttribute("profile_image",user.getProfileImage());
				
				
			} catch (NumberFormatException | SQLException | DatabaseConnectionException e) {

				e.printStackTrace();
			}
			
			request.getRequestDispatcher("/WEB-INF/pages/patient-new-testimonial.jsp").forward(request, response);

			
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		String rating = request.getParameter("rating");
		String feedback = request.getParameter("feedback");

		
		HttpSession session = request.getSession(false);
		if (session == null) {
		    response.sendRedirect("login"); // or show an error page
		    return;
		}
		
		Testimonial testimonial = new Testimonial();
		
		String user_id = String.valueOf(CookieUtility.getCookieValue(request,"user_id"));

		testimonial.setPatientId(Integer.parseInt(user_id));
		testimonial.setRating(Integer.parseInt(rating));
		testimonial.setContent(feedback);
		
		try {
			TestimonialService.createTestimonial(testimonial);
		} catch (DatabaseConnectionException e) {
			e.printStackTrace();
		}
		
		// TODO Auto-generated method stub
		doGet(request, response);
		
	}

}

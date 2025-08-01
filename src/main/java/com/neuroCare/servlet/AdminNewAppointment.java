package com.neuroCare.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import java.sql.Time;

import com.neuroCare.config.DatabaseConfig.DatabaseConnectionException;
import com.neuroCare.model.Appointment;
import com.neuroCare.service.AdminService;
import com.neuroCare.utility.CookieUtility;

/**
 * Servlet implementation class AdminNewAppointment
 */
@WebServlet("/admin/appointments/new")
public class AdminNewAppointment extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public AdminNewAppointment() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub

		request.getRequestDispatcher("/WEB-INF/pages/admin-new-appointment.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		try {

			// 1. Get parameters from request
			int doctorId = Integer.parseInt(request.getParameter("doctor_id"));

			Date appointmentDate = Date.valueOf(request.getParameter("appointment_date"));
			Time appointmentTime = Time.valueOf(request.getParameter("appointment_time") + ":00"); // Ensure time format
			String patientDescription = request.getParameter("patient_description");
			String doctorDescription = request.getParameter("doctor_prescription");

			Integer patientId;
			String patientIdString;

			patientIdString = request.getParameter("user_id");

			patientId = Integer.parseInt(patientIdString);

			// 2. Create Appointment object
			Appointment appointment = new Appointment();
			appointment.setDoctorId(doctorId);
			appointment.setPatientId(patientId);
			appointment.setAppointmentDate(appointmentDate);
			appointment.setAppointmentTime(appointmentTime);
			appointment.setPatientDescription(patientDescription);
			appointment.setDoctorPrescription(doctorDescription);


			// Status defaults to 'pending' in service layer

			// 3. Check if time slot is available
			if (!AdminService.isTimeSlotAvailable(doctorId, appointmentDate, appointmentTime)) {
				request.setAttribute("errorMessage", "This time slot is already booked. Please choose another time.");
				request.getRequestDispatcher("/admin/appointments/new").forward(request, response);
				return;
			}

			// 4. Save appointment
			boolean created = AdminService.createAppointment(appointment);
			

			// 5. Handle response
			if (created) {
				request.getSession().setAttribute("successMessage", "Appointment booked successfully!");
				response.sendRedirect(request.getContextPath() + "/admin/appointments");
			} else {
				request.setAttribute("errorMessage", "Failed to book appointment. Please try again.");
				request.getRequestDispatcher("/book-appointment.jsp").forward(request, response);
			}

		} catch (IllegalArgumentException e) {
			// Handle invalid date/time format
			request.setAttribute("errorMessage",
					"Invalid date or time format. Please use YYYY-MM-DD and HH:MM format.");
			request.getRequestDispatcher("/book-appointment.jsp").forward(request, response);

		} catch (SQLException | DatabaseConnectionException e) {
			e.printStackTrace();
			request.setAttribute("errorMessage", "Database error: " + e.getMessage());
			request.getRequestDispatcher("/error.jsp").forward(request, response);
		}

	}

}

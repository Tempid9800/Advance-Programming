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
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.Enumeration;
import java.util.List;

import com.neuroCare.config.DatabaseConfig.DatabaseConnectionException;
import com.neuroCare.model.Appointment;
import com.neuroCare.model.User;
import com.neuroCare.service.AdminService;
import com.neuroCare.service.DoctorService;
import com.neuroCare.service.UserService;
import com.neuroCare.utility.CookieUtility;

/**
 * Servlet implementation class PatientUpdateAppointmentServlet
 */
@WebServlet("/patient/appointment/update")
public class PatientAppointmentUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public PatientAppointmentUpdateServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String userId = CookieUtility.getCookieValue(request, "user_id");
		System.out.print("User Id : "+userId);

		if (userId != null) {
			try {
				User user = UserService.getUserById(Integer.parseInt(userId));

				request.setAttribute("first_name", user.getFirstName());
				request.setAttribute("last_name", user.getLastName());
				request.setAttribute("email", user.getEmail());
				request.setAttribute("phone_number", user.getPhone());
				request.setAttribute("address", user.getAddress());
				request.setAttribute("profile_image", user.getProfileImage());

				Timestamp timestamp = user.getCreatedAt();
				LocalDateTime dateTime = timestamp.toLocalDateTime();
				int year = dateTime.getYear();
				

				request.setAttribute("created_at", year);
				
				
				String appointmentIdStr =  request.getParameter("appointmentId");
				
				if(appointmentIdStr != null) {
				
				Integer appointmentId = Integer.parseInt(appointmentIdStr);
				

				
				Appointment appointment = AdminService.getAppointmentById(appointmentId);
				
				request.setAttribute("appointment", appointment);
				request.setAttribute("doctors", AdminService.getAllDoctors());
				
				request.setAttribute("doctor_id", appointment.getDoctorId());
				request.setAttribute("appointment_date", appointment.getAppointmentDate());
				request.setAttribute("patient_description", appointment.getPatientDescription());
				request.setAttribute("appointment_time", appointment.getAppointmentTime());

				request.getRequestDispatcher("/WEB-INF/pages/patient-appointments-update.jsp").forward(request, response);
				}else {
					request.getRequestDispatcher("/WEB-INF/pages/patient-appointments-update.jsp").forward(request, response);

					
				}


			} catch (NumberFormatException | SQLException | DatabaseConnectionException e) {
				e.printStackTrace();
			}
		}

		
	
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		try {
			
			Enumeration<String> parameterNames = request.getParameterNames();

			System.out.println("---- Request Parameters ----");

			while (parameterNames.hasMoreElements()) {
			    String paramName = parameterNames.nextElement();
			    String paramValue = request.getParameter(paramName);
			    System.out.println(paramName + " = " + paramValue);
			}

			System.out.println("----------------------------");

			int doctorId = Integer.parseInt(request.getParameter("doctor_id"));


			Date appointmentDate = Date.valueOf(request.getParameter("appointment_date"));
			Time appointmentTime = Time.valueOf(request.getParameter("appointment_time")+":00"); // Ensure time format
			System.out.print(appointmentTime);
			String patientDescription = request.getParameter("patient_description");

			
			int appointmentId = Integer.parseInt(request.getParameter("appointment_id"));
			Appointment appointment = AdminService.getAppointmentById(appointmentId);

          

			// 2. Create Appointment object
			appointment.setDoctorId(doctorId);
			appointment.setAppointmentDate(appointmentDate);
			appointment.setAppointmentTime(appointmentTime);
			appointment.setPatientDescription(patientDescription);

			System.out.print(appointment.toString());

			// Status defaults to 'pending' in service layer

			// 3. Check if time slot is available
//			if (!AdminService.isTimeSlotAvailable(doctorId, appointmentDate, appointmentTime)) {
//				request.setAttribute("errorMessage", "This time slot is already booked. Please choose another time.");
//				response.sendRedirect("/neuroCare/patient/appointments");
//				return;
//			}

			// 4. Save appointment
			boolean updated = AdminService.updateAppointment(appointment);

			System.out.print(updated);

			// 5. Handle response
			if (updated) {
				request.getSession().setAttribute("successMessage", "Appointment updated successfully!");
				response.sendRedirect(request.getContextPath() + "/patient/appointments");
			} else {
				request.setAttribute("errorMessage", "Failed to edit appointment. Please try again.");
				response.sendRedirect("/neuroCare/patient/appointments");
			}

		} catch (IllegalArgumentException e) {


			// Handle invalid date/time format
			request.setAttribute("errorMessage",
					"Invalid date or time format. Please use YYYY-MM-DD and HH:MM format.");
			response.sendRedirect("/neuroCare/patient/appointments");

		} catch (SQLException | DatabaseConnectionException e) {


			e.printStackTrace();
			request.setAttribute("errorMessage", "Database error: " + e.getMessage());
			request.getRequestDispatcher("/error.jsp").forward(request, response);
		}
		}

}

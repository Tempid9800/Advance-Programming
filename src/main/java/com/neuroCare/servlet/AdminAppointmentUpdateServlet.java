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
import java.util.List;

import com.neuroCare.config.DatabaseConfig.DatabaseConnectionException;
import com.neuroCare.model.Appointment;
import com.neuroCare.model.Doctor;
import com.neuroCare.model.User;
import com.neuroCare.service.AdminService;
import com.neuroCare.service.DoctorService;
import com.neuroCare.service.UserService;

/**
 * Servlet implementation class AdminDashboardServlet
 */
@WebServlet("/admin/appointments/update/*")
public class AdminAppointmentUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdminAppointmentUpdateServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            // 1. Get the appointment ID from the URL path (e.g., /update/5)
            String pathInfo = request.getPathInfo(); // "/5"
            if (pathInfo == null || pathInfo.length() <= 1) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid appointment ID");
                return;
            }

            int appointmentId = Integer.parseInt(pathInfo.substring(1));

            // 2. Get appointment details
            Appointment appointment = AdminService.getAppointmentById(appointmentId);

            // 3. Get list of doctors and patients
            List<User> patientList = UserService.getAllUsers();

            // 4. Set attributes for the JSP
            request.setAttribute("patientList", patientList);
            request.setAttribute("doctorList", AdminService.getAllDoctors());;
            request.setAttribute("appointment", appointment);

            // 5. Forward to JSP
            request.getRequestDispatcher("/WEB-INF/pages/admin-update-appointment.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid appointment ID format");
        } catch (Exception e) {
            throw new ServletException("Error loading appointment edit page", e);
        }
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
        try {
            request.setCharacterEncoding("UTF-8"); // Ensure proper encoding

            // Extract parameters from form
            String pathInfo = request.getPathInfo(); // "/5"
            if (pathInfo == null || pathInfo.length() <= 1) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid appointment ID");
                return;
            }

            int appointmentId = Integer.parseInt(pathInfo.substring(1));
            int userId = Integer.parseInt(request.getParameter("user_id"));
            int doctorId = Integer.parseInt(request.getParameter("doctor_id"));
            Date appointmentDate = Date.valueOf(request.getParameter("appointment_date"));
            Time appointmentTime = Time.valueOf(request.getParameter("appointment_time") + ":00"); // "HH:mm" → "HH:mm:00"
            String status = request.getParameter("status");
            String patientDescription = request.getParameter("patient_description");
            String doctorPrescription = request.getParameter("doctor_prescription");

            // Get appointment object from DB
            Appointment appointment = AdminService.getAppointmentById(appointmentId);
            if (appointment == null) {
                request.getSession().setAttribute("errorMessage", "Appointment not found.");
                response.sendRedirect(request.getContextPath() + "/admin/appointments");
                return;
            }

            // Set new values
            appointment.setPatientId(userId);
            appointment.setDoctorId(doctorId);
            appointment.setAppointmentDate(appointmentDate);
            appointment.setAppointmentTime(appointmentTime);
            appointment.setStatus(status);
            appointment.setPatientDescription(patientDescription);
            appointment.setDoctorPrescription(doctorPrescription);

            // Call service to update
            boolean updated = AdminService.updateAppointment(appointment);

            if (updated) {
                request.getSession().setAttribute("successMessage", "Appointment updated successfully.");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update appointment.");
            }

            response.sendRedirect(request.getContextPath() + "/admin/appointments");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error updating appointment: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}

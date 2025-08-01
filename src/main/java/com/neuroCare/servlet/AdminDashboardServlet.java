package com.neuroCare.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.neuroCare.config.DatabaseConfig.DatabaseConnectionException;
import com.neuroCare.model.Appointment;
import com.neuroCare.model.User;
import com.neuroCare.service.AdminService;
import com.neuroCare.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;


    public AdminDashboardServlet() {
        super();
    }

	
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
            List<Appointment> appointments = AdminService.getAllAppointments();
            
            List<User> totalPatients = UserService.getAllUsers();
            request.setAttribute("users", totalPatients);
            request.setAttribute("appointments", AdminService.getAllAppointments());
            request.setAttribute("doctors", AdminService.getAllDoctors());

            request.setAttribute("appointments", appointments);
        } catch (SQLException e) { 
            ((Throwable) e).printStackTrace();
            request.setAttribute("errorMessage", "Error fetching appointments");
        } catch (DatabaseConnectionException e) {
			e.printStackTrace();
		}
		request.getRequestDispatcher("/WEB-INF/pages/admin-dashboard.jsp").forward(request, response);
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}

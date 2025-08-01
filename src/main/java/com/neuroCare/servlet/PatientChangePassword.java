package com.neuroCare.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

import org.mindrot.bcrypt.BCrypt;

import com.neuroCare.config.DatabaseConfig.DatabaseConnectionException;
import com.neuroCare.model.User;
import com.neuroCare.service.UserService;
import com.neuroCare.utility.CookieUtility;

/**
 * Servlet implementation class PatientChangePassword
 */
@WebServlet("/patient/change-password")
public class PatientChangePassword extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public PatientChangePassword() {
        super();

    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.sendRedirect(request.getContextPath() + "/patient/profile");

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		String currentPassword = request.getParameter("current_password");
	    String newPassword = request.getParameter("new_password");

	    System.out.println("Current Password (input): " + currentPassword);
	    System.out.println("New Password (input): " + newPassword);

	    String loggedInUserId = (String) CookieUtility.getCookieValue(request, "user_id");

	    System.out.println("Logged-in user id from cookie: " + loggedInUserId);

	    if (loggedInUserId == null) {
	        System.out.println("User not logged in, redirecting to login.");
	        response.sendRedirect(request.getContextPath() + "/login");
	        return;
	    }

	    try {
	    	System.out.print("User Id : "+loggedInUserId );
	        User userFromDb = UserService.getUserById(Integer.parseInt(loggedInUserId));
	        System.out.println("Fetched user from DB: " + userFromDb);

	        if (userFromDb == null) {
	            System.out.println("User not found in database.");
	            request.setAttribute("error", "User not found.");
	            request.getRequestDispatcher("/patient/profile/change-password.jsp").forward(request, response);
	            return;
	        }

	        System.out.println("Stored password hash: " + userFromDb.getPassword());

	        boolean passwordMatch = BCrypt.checkpw(currentPassword, userFromDb.getPassword());
	        System.out.println("Password match result: " + passwordMatch);

	        if (!passwordMatch) {
	            System.out.println("Password mismatch.");
	            request.setAttribute("error", "Current password is incorrect.");
	            request.getRequestDispatcher("/patient/profile/change-password.jsp").forward(request, response);
	            return;
	        }

	        String hashedNewPassword = BCrypt.hashpw(newPassword, BCrypt.gensalt());
	        System.out.println("Hashed new password: " + hashedNewPassword);

	        try {
	            boolean updated = UserService.updateUserPassword(userFromDb.getUserId(), hashedNewPassword);
	            System.out.println("Password update result: " + updated);
	        } catch (DatabaseConnectionException e) {
	            System.out.println("Exception while updating password:");
	            e.printStackTrace();
	        }

	    } catch (SQLException | DatabaseConnectionException e) {
	        System.out.println("Exception during password change process:");
	        e.printStackTrace();
	    }

	    System.out.println("Password change completed successfully.");
	    request.setAttribute("success", "Password changed successfully.");
		doGet(request, response);
	}

	

}

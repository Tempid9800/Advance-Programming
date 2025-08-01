package com.neuroCare.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.Arrays;
import java.util.Enumeration;

import com.neuroCare.config.DatabaseConfig.DatabaseConnectionException;
import com.neuroCare.model.User;
import com.neuroCare.service.UserService;
import com.neuroCare.utility.ImageHandler;
import com.neuroCare.utility.ValidationUtil;

import at.favre.lib.crypto.bcrypt.BCrypt;

/**
 * Servlet implementation class AdminNewUsersServlet
 */
@WebServlet("/admin/users/new")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, 
maxFileSize = 1024 * 1024 * 10, // 4 MB
maxRequestSize = 1024 * 1024 * 50) // 20 MB
public class AdminNewUsersServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdminNewUsersServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		request.getRequestDispatcher("/WEB-INF/pages/admin-users-new.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		    
	    String firstName = request.getParameter("first_name");
	    String lastName = request.getParameter("last_name");
	    String email = request.getParameter("email");
	    String phone = request.getParameter("phone");
	    String address = request.getParameter("address");
	    String dobString = request.getParameter("dob");
	    String password = request.getParameter("password");
	    String confirmPassword = request.getParameter("confirm_password");
	    
	    System.out.println("ewerwerweer" + dobString);

	  
	    Timestamp dob = null;

	    if (dobString == null || dobString.isEmpty()) {
	        request.setAttribute("error", "Please enter your date of birth.");
	        request.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(request, response);
	        return;
	    } else {
	        try {
	            // Parse the string to LocalDate (expecting yyyy-MM-dd format)
	            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
	            LocalDate localDate = LocalDate.parse(dobString, formatter);

	            // Validate age
	            if (!ValidationUtil.isAgeAtLeast16(localDate)) {
	                request.setAttribute("error", "You must be at least 16 years old to register.");
	                request.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(request, response);
	                return;
	            }

	            // Convert to SQL Timestamp
	            LocalDateTime localDateTime = localDate.atStartOfDay(); // 00:00:00 time
	            dob = Timestamp.valueOf(localDateTime); // Convert to java.sql.Timestamp

	        } catch (DateTimeParseException e) {
	            request.setAttribute("error", "Invalid date format. Please use yyyy-MM-dd.");
	            request.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(request, response);
	            return;
	        }
	    }


	    if (!ValidationUtil.isValidPassword(password)) {
	        request.setAttribute("error", "Password must be at least 8 characters long and include an uppercase letter, a digit, and a special character.");
	        request.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(request, response);
	        return;
	    }

	    if (!ValidationUtil.doPasswordsMatch(password, confirmPassword)) {
	        request.setAttribute("error", "Passwords do not match.");
	        request.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(request, response);
	        return;
	    }
	    
	    String imagePath = ImageHandler.uploadImageToSubfolder(request.getPart("profile_image"), request, "users");

	    // All validation passed, proceed to create the user
	    User user = new User();
	    user.setFirstName(firstName);
	    user.setLastName(lastName);
	    user.setEmail(email);
	    user.setPhone(phone);
	    user.setAddress(address);
	    user.setDob(dob);
	    user.setPassword(BCrypt.withDefaults().hashToString(12, password.toCharArray()));
	    user.setProfileImage(imagePath);
	    user.setActive(true);
	    user.setCreatedAt(new Timestamp(Instant.now().toEpochMilli()));

	    	System.out.println(user);
	    	
	        try {
				User returnedUser = UserService.registerUser(user);
		    	System.out.println("User added Successfully.");
		    	
	            response.sendRedirect("/neuroCare/admin/users");


				
			} catch (DatabaseConnectionException e) {
	            response.sendRedirect("/neuroCare/admin/users/new");

				// TODO Auto-generated catch block
				e.printStackTrace();
			}

	}

}

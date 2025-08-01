package com.neuroCare.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.List;


import com.neuroCare.model.User;
import com.neuroCare.service.AdminService;
import com.neuroCare.service.UserService;
import com.neuroCare.utility.ImageHandler;

import at.favre.lib.crypto.bcrypt.BCrypt;

@WebServlet("/admin/user/update/*")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, 
    maxFileSize = 1024 * 1024 * 10, // 10 MB
    maxRequestSize = 1024 * 1024 * 50) // 50 MB
public class AdminUserUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // List of roles to populate the dropdown
    private static final List<String> ROLES = Arrays.asList(
        "admin",
        "patient"
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            // 1. Get the user ID from the URL path
            String pathInfo = request.getPathInfo();
            if (pathInfo == null || pathInfo.length() <= 1) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid user ID");
                return;
            }

            int userId = Integer.parseInt(pathInfo.substring(1));

            // 2. Get user details
            User user = UserService.getUserById(userId);
            if (user == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found");
                return;
            }

            // 3. Set attributes for the JSP
            request.setAttribute("user", user);
            request.setAttribute("roles", ROLES);

            // 4. Forward to JSP
            request.getRequestDispatcher("/WEB-INF/pages/admin-users-update.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid user ID format");
        } catch (Exception e) {
            throw new ServletException("Error loading user update page", e);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
        	
        	
        	
            // Set character encoding first
            request.setCharacterEncoding("UTF-8");

            // 1. Get the user ID from the URL path
            String pathInfo = request.getPathInfo();
            if (pathInfo == null || pathInfo.length() <= 1) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid user ID");
                return;
            }

            int userId = Integer.parseInt(pathInfo.substring(1));

            // 2. Get existing user
            User user = UserService.getUserById(userId);
            if (user == null) {
                request.getSession().setAttribute("errorMessage", "User not found.");
                response.sendRedirect(request.getContextPath() + "/admin/users");
                return;
            }

            // 3. Validate required fields
            String firstName = request.getParameter("first_name");
            if (firstName == null || firstName.trim().isEmpty()) {
                request.getSession().setAttribute("errorMessage", "First name is required");
                response.sendRedirect(request.getContextPath() + "/admin/user/update/" + userId);
                return;
            }

            // 4. Update user details from form parameters
            user.setFirstName(firstName.trim());
            user.setLastName(request.getParameter("last_name").trim());
            user.setEmail(request.getParameter("email").trim());
            user.setPhone(request.getParameter("phone").trim());
            user.setAddress(request.getParameter("address").trim());
            user.setRole(request.getParameter("role").trim());
            
            String dobString = request.getParameter("dob");
            if (dobString != null && !dobString.isEmpty()) {
                try {
                    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
                    user.setDob(new Timestamp(dateFormat.parse(dobString).getTime()));

                } catch (ParseException e) {
                    request.getSession().setAttribute("errorMessage", "Invalid date format");
                    response.sendRedirect(request.getContextPath() + "/admin/user/update/" + userId);
                    return;
                }
            }


            // Handle password update if provided
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirm_password");
            if (password != null && !password.isEmpty()) {
                if (!password.equals(confirmPassword)) {
                    request.getSession().setAttribute("errorMessage", "Passwords do not match");
                    response.sendRedirect(request.getContextPath() + "/admin/user/update/" + userId);
                    return;
                }
                user.setPassword(BCrypt.withDefaults().hashToString(12, password.toCharArray())); 
            }

            // 5. Handle profile image upload if present
            Part filePart = request.getPart("profile_image");
            if (filePart != null && filePart.getSize() > 0) {
                try {
                    String profileImagePath = ImageHandler.uploadImageToSubfolder(filePart, request, "user");
                    user.setProfileImage(profileImagePath);
                } catch (Exception e) {
                    request.getSession().setAttribute("errorMessage", "Error uploading image: " + e.getMessage());
                    response.sendRedirect(request.getContextPath() + "/admin/user/update/" + userId);
                    return;
                }
            }

            // 6. Call service to update
            boolean updated = UserService.updateUser(user);

            if (updated) {
                request.getSession().setAttribute("successMessage", "User updated successfully.");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update user.");
            }

            response.sendRedirect(request.getContextPath() + "/admin/users");

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error updating user: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/users");
        }
    }
}
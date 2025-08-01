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
import java.util.Arrays;
import java.util.Enumeration;
import java.util.List;
import java.util.Map;

import com.neuroCare.model.Doctor;
import com.neuroCare.service.AdminService;
import com.neuroCare.service.DoctorService;
import com.neuroCare.utility.ImageHandler;

@WebServlet("/admin/doctor/update/*")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, 
maxFileSize = 1024 * 1024 * 10, // 4 MB
maxRequestSize = 1024 * 1024 * 50) // 20 MB
public class AdminDoctorUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // List of specializations to populate the dropdown
    private static final List<String> SPECIALIZATIONS = Arrays.asList(
    	    "General Neurologist",
    	    "Neurosurgeon",
    	    "Pediatric Neurologist",
    	    "Epileptologist",
    	    "Stroke Specialist",
    	    "Neuro-oncologist",
    	    "Neurophysiologist",
    	    "Headache Specialist",
    	    "Multiple Sclerosis Specialist",
    	    "Neurocritical Care Specialist",
    	    "Neuroimmunologist",
    	    "Other"
    	);


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
        	
        	System.out.println("kak");
            // 1. Get the doctor ID from the URL path
            String pathInfo = request.getPathInfo();
            if (pathInfo == null || pathInfo.length() <= 1) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid doctor ID");
                return;
            }

            int doctorId = Integer.parseInt(pathInfo.substring(1));

            // 2. Get doctor details
            Doctor doctor = AdminService.getDoctorById(doctorId);
            if (doctor == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Doctor not found");
                return;
            }

            // 3. Set attributes for the JSP
            request.setAttribute("doctor", doctor);
            request.setAttribute("specializations", SPECIALIZATIONS);

            // 4. Forward to JSP
            request.getRequestDispatcher("/WEB-INF/pages/admin-update-doctor.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid doctor ID format");
        } catch (Exception e) {
            throw new ServletException("Error loading doctor update page", e);
        }
    }
    
    
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Set character encoding first
            request.setCharacterEncoding("UTF-8");
            
           

            // 1. Get the doctor ID from the URL path
            String pathInfo = request.getPathInfo();
            if (pathInfo == null || pathInfo.length() <= 1) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid doctor ID");
                return;
            }

            int doctorId = Integer.parseInt(pathInfo.substring(1));

            // 2. Get existing doctor
            Doctor doctor = AdminService.getDoctorById(doctorId);
            if (doctor == null) {
                request.getSession().setAttribute("errorMessage", "Doctor not found.");
                response.sendRedirect(request.getContextPath() + "/admin/doctors");
                return;
            }

            // 3. Validate required fields
            String firstName = request.getParameter("first_name");
            if (firstName == null || firstName.trim().isEmpty()) {
                request.getSession().setAttribute("errorMessage", "First name is required");
                response.sendRedirect(request.getContextPath() + "/admin/doctor/update/" + doctorId);
                return;
            }

            // 4. Update doctor details from form parameters
            doctor.setFirstName(firstName.trim());
            doctor.setLastName(request.getParameter("last_name").trim());
            doctor.setEmail(request.getParameter("email").trim());
            doctor.setPhone(request.getParameter("phone").trim());
            doctor.setAddress(request.getParameter("address").trim());
            doctor.setSpecialization(request.getParameter("specialization").trim());
            doctor.setQualifications(request.getParameter("qualifications").trim());
            
            // Handle consultation fee with validation
            try {
                int fee = Integer.parseInt(request.getParameter("consultationFee"));
                if (fee <= 0) {
                    throw new NumberFormatException("Fee must be positive");
                }
                doctor.setConsultationFee(fee);
            } catch (NumberFormatException e) {
                request.getSession().setAttribute("errorMessage", "Invalid consultation fee");
                response.sendRedirect(request.getContextPath() + "/admin/doctor/update/" + doctorId);
                return;
            }

            // 5. Handle profile image upload if present
            Part filePart = request.getPart("profile_image");
            if (filePart != null && filePart.getSize() > 0) {
                try {
                    String profileImagePath = ImageHandler.uploadImageToSubfolder(filePart, request, "doctor");
                    doctor.setProfileImage(profileImagePath);
                } catch (Exception e) {
                    request.getSession().setAttribute("errorMessage", "Error uploading image: " + e.getMessage());
                    response.sendRedirect(request.getContextPath() + "/admin/doctor/update/" + doctorId);
                    return;
                }
            }

            // 6. Call service to update
            boolean updated = AdminService.updateDoctor(doctor);

            if (updated) {
                request.getSession().setAttribute("successMessage", "Doctor updated successfully.");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update doctor.");
            }

            response.sendRedirect(request.getContextPath() + "/admin/doctors");

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Error updating doctor: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/doctors");
        }
    }
}
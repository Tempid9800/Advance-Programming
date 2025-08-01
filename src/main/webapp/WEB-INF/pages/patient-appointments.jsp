<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.neuroCare.model.Appointment"%>
<%@ page import="com.neuroCare.service.DoctorService"%>
<%@ page import="com.neuroCare.model.Doctor"%>
<%@ page import="java.util.List"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Appointments - NeuroCare</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #5d5fef;
            --primary-dark: #4b4dbf;
            --secondary: #a5a6f6;
            --accent: #6c63ff;
            --dark: #2b2d42;
            --light: #f8f9fa;
            --danger: #ef476f;
            --success: #06d6a0;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        
        body {
            background-color: #f5f5f7;
            color: #333;
        }
        
        .portal-container {
            display: flex;
            min-height: 100vh;
        }
        
        /* Sidebar Styles - NeuroCare Theme */
        .sidebar {
            width: 280px;
            background-color: white;
            color: #2b2d42;
            position: fixed;
            height: 100vh;
            z-index: 100;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
        }
        
        .sidebar-header {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid rgba(0,0,0,0.1);
        }
        
        .sidebar-header h3 {
            color: var(--primary);
            font-size: 1.5rem;
            font-weight: 600;
            margin: 0;
        }
        
        .sidebar-user {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid rgba(0,0,0,0.1);
        }
        
        .sidebar-user img {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 10px;
            border: 3px solid var(--secondary);
        }
        
        .user-name {
            font-weight: 600;
            color: var(--dark);
            font-size: 1.1rem;
            margin-top: 5px;
        }
        
        .user-email {
            color: #666;
            font-size: 0.9rem;
            margin-top: 5px;
        }
        
        .sidebar-nav {
            list-style: none;
            padding: 15px 0;
            flex-grow: 1;
        }
        
        .sidebar-nav li {
            margin: 5px 15px;
        }
        
        .sidebar-nav li a {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            text-decoration: none;
            color: var(--dark);
            border-radius: 8px;
            transition: all 0.3s;
            font-weight: 500;
        }
        
        .sidebar-nav li a i {
            margin-right: 12px;
            font-size: 18px;
            color: var(--primary);
            width: 24px;
            text-align: center;
        }
        
        .sidebar-nav li a:hover,
        .sidebar-nav li.active a {
            background-color: var(--primary);
            color: white;
        }
        
        .sidebar-nav li a:hover i,
        .sidebar-nav li.active a i {
            color: white;
        }
        
        .logout-link a {
            color: var(--danger);
        }
        
        .logout-link a:hover {
            background-color: var(--danger);
            color: white;
        }
        
        /* Main Content */
        .main-content {
            flex: 1;
            margin-left: 280px;
            padding: 30px;
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .page-title {
            font-size: 28px;
            color: var(--dark);
            font-weight: 600;
        }
        
        .book-now-btn {
            display: inline-block;
            padding: 12px 20px;
            background-color: var(--primary);
            color: white;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
        }
        
        .book-now-btn:hover {
            background-color: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        /* Appointments Container */
        .appointments-container {
            background-color: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
        }
        
        /* Appointments Table */
        .appointments-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .appointments-table th {
            text-align: left;
            padding: 15px;
            background-color: #f8f9fa;
            color: #666;
            font-weight: 500;
            border-bottom: 2px solid #eee;
        }
        
        .appointments-table td {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }
        
        .appointments-table tr:hover {
            background-color: #f9f9ff;
        }
        
        .appointment-actions {
            display: flex;
            gap: 10px;
        }
        
        .appointment-action {
            padding: 8px 12px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            border: none;
            display: inline-flex;
            align-items: center;
        }
        
        .appointment-action i {
            margin-right: 6px;
        }
        
        .appointment-action.edit {
            background-color: rgba(108, 99, 255, 0.1);
            color: var(--accent);
        }
        
        .appointment-action.edit:hover {
            background-color: var(--accent);
            color: white;
        }
        
        .appointment-action.cancel {
            background-color: rgba(239, 71, 111, 0.1);
            color: var(--danger);
        }
        
        .appointment-action.cancel:hover {
            background-color: var(--danger);
            color: white;
        }
        
        /* Status Badges */
        .status-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .status-confirmed {
            background-color: rgba(6, 214, 160, 0.1);
            color: #06a075;
        }
        
        .status-pending {
            background-color: rgba(237, 137, 54, 0.1);
            color: #c46a21;
        }
        
        .status-cancelled {
            background-color: rgba(239, 71, 111, 0.1);
            color: var(--danger);
        }
        
        /* Responsive Styles */
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }
            
            .main-content {
                margin-left: 0;
            }
            
            .appointments-table {
                display: block;
                overflow-x: auto;
            }
            
            .appointment-actions {
                flex-direction: column;
                gap: 8px;
            }
        }
    </style>
</head>
<body>
 <!-- Sidebar - NeuroCare Style -->
<div class="sidebar">
    <div class="sidebar-header">
        <h3>Neuro Care</h3>
    </div>

    <div class="sidebar-user">
        <img
            src="${pageContext.request.contextPath}/images/<%=request.getAttribute("profile_image")%>"
            width="100" height="100"
            style="border-radius: 50%; object-fit: cover; aspect-ratio: 1; margin-bottom:10px" />
        <div class="user-name"><%=request.getAttribute("first_name")%>
            <%=request.getAttribute("last_name")%>
        </div>
        <div class="user-email"><%=request.getAttribute("email")%></div>
    </div>

    <ul class="sidebar-nav">
        <li ><a href="/patient/dashboard"> 
            <i class="fas fa-home"></i> 
            <span>Dashboard</span>
        </a></li>
        <li class="active"><a href="/patient/appointments"> 
            <i class="fas fa-calendar-alt"></i> 
            <span>My Appointments</span>
        </a></li>
        <li><a href="/patient/appointments/new"> 
            <i class="fas fa-plus-circle"></i> 
            <span>Book Appointment</span>
        </a></li>
        <li class=""><a href="/patient/testimonial"> 
            <i class="fas fa-comment-medical"></i> 
            <span>Give Testimonial</span>
        </a></li>
        <li><a href="/patient/profile"> 
            <i class="fas fa-user-circle"></i> 
            <span>My Profile</span>
        </a></li>
        
        </br>
        </br>
        </br>
        </br> </br> </br>

        <li class="logout-link"><a href="/logout"> 
            <i class="fas fa-sign-out-alt"></i> 
            <span>Logout</span>
        </a></li>
    </ul>
</div>


        <!-- Main Content -->
        <div class="main-content">
            <div class="page-header">
                <h1 class="page-title">My Neurological Consultations</h1>
                <a href="/patient/appointments/new" class="book-now-btn">
                    <i class="fas fa-plus"></i> Book New Consultation
                </a>
            </div>

            <div class="appointments-container">
                <table class="appointments-table">
                    <thead>
                        <tr>
                            <th>Date and Time</th>
                            <th>Neurologist</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
                        if (appointments != null) {
                            for (Appointment appointment : appointments) {
                                Doctor doctor = DoctorService.getDoctorById(appointment.getDoctorId());
                        %>
                        <tr>
                            <td><%=appointment.getAppointmentDate()%> - <%=appointment.getAppointmentTime()%></td>
                            <td> <%=doctor.getFirstName()%> <%=doctor.getLastName()%></td>
                            <td>
                                <div class="appointment-actions">
                                    <form method="get"
                                        action="${pageContext.request.contextPath}/patient/appointment/update">
                                        <input type="hidden" name="action" value="update"> 
                                        <input type="hidden" name="appointmentId" 
                                            value="<%=appointment.getAppointmentId()%>">
                                        <button type="submit" class="appointment-action edit">
                                            <i class="fas fa-pencil-alt"></i> Edit
                                        </button>
                                    </form>
                                    
                                    <form method="post"
                                        action="${pageContext.request.contextPath}/patient/appointments">
                                        <input type="hidden" name="action" value="delete"> 
                                        <input type="hidden" name="appointmentId"
                                            value="<%=appointment.getAppointmentId()%>">
                                        <button type="submit" class="appointment-action cancel"
                                            onclick="return confirm('Are you sure you want to cancel this neurological consultation?');">
                                            <i class="fas fa-times-circle"></i> Cancel
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <%
                            }
                        }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
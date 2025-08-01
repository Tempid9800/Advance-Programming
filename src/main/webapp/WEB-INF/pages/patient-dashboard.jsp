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
    <title>Patient Portal - NeuroCare</title>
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
        
        /* Portal Container */
        .portal-container {
            display: flex;
            min-height: 100vh;
        }
        
        /* Sidebar Styles */
        .sidebar {
            width: 280px;
            background-color: white;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
            position: fixed;
            height: 100vh;
            z-index: 100;
            transition: all 0.3s;
            overflow-y: auto;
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
        
        .current-date {
            color: #666;
            font-weight: 500;
        }
        
        /* Stats Cards */
        .stats-grid {
            display: flex;
justify-content:space-between;
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 15px rgba(0,0,0,0.1);
        }
        
        .stat-card-header {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            color: white;
            font-size: 20px;
        }
        
        .icon-primary {
            background-color: var(--primary);
        }
        
        .icon-success {
            background-color: var(--success);
        }
        
        .icon-accent {
            background-color: var(--accent);
        }
        
        .stat-title {
            font-size: 16px;
            color: #666;
            margin-bottom: 5px;
        }
        
        .stat-value {
            font-size: 24px;
            font-weight: 600;
            color: var(--dark);
        }
        
        .stat-card-content {
            margin-bottom: 20px;
            color: #666;
        }
        
        .stat-card-action {
            display: inline-block;
            padding: 8px 20px;
            background-color: rgba(93, 95, 239, 0.1);
            color: var(--primary);
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
        }
        
        .stat-card-action:hover {
            background-color: var(--primary);
            color: white;
        }
        
        /* Appointments Section */
        .appointments-section {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
        }
        
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .section-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--dark);
        }
        
        .view-all {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }
        
        .view-all:hover {
            text-decoration: underline;
        }
        
        .appointments-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .appointments-table th {
            text-align: left;
            padding: 15px;
            border-bottom: 1px solid #eee;
            color: #666;
            font-weight: 500;
        }
        
        .appointments-table td {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }
        
        .appointments-table tr:last-child td {
            border-bottom: none;
        }
        
        .appointment-actions {
            display: flex;
            gap: 10px;
        }
        
        .appointment-action {
            background: none;
            border: none;
            font-size: 14px;
            cursor: pointer;
            padding: 5px 10px;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        .appointment-action.cancel {
            color: var(--danger);
            background-color: rgba(239, 71, 111, 0.1);
        }
        
        .appointment-action.cancel:hover {
            background-color: var(--danger);
            color: white;
        }
        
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
        @media (max-width: 992px) {
            .stats-grid {
                grid-template-columns: 1fr 1fr;
            }
        }
        
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }
            
            .main-content {
                margin-left: 0;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .appointments-table {
                display: block;
                overflow-x: auto;
            }
        }
    </style>
</head>

<body>
	<div class="portal-container">
		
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
        <li class="active"><a href="/patient/dashboard"> 
            <i class="fas fa-home"></i> 
            <span>Dashboard</span>
        </a></li>
        <li><a href="/patient/appointments"> 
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

<style>
/* Sidebar Styles - NeuroCare Theme */
.sidebar {
    width: 250px;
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
    color: #5d5fef;
    font-size: 1.5rem;
    font-weight: 600;
    margin: 0;
}

.sidebar-user {
    padding: 20px;
    text-align: center;
    border-bottom: 1px solid rgba(0,0,0,0.1);
}

.user-name {
    font-weight: 600;
    color: #2b2d42;
    margin-top: 10px;
    font-size: 1.1rem;
}

.user-email {
    color: #666;
    font-size: 0.9rem;
    margin-top: 5px;
}

.sidebar-nav {
    list-style-type: none;
    padding: 15px 0;
    flex-grow: 1;
    margin: 0;
}

.sidebar-nav li {
    margin: 5px 15px;
}

.sidebar-nav li a {
    padding: 12px 20px;
    display: flex;
    align-items: center;
    text-decoration: none;
    color: #2b2d42;
    border-radius: 8px;
    transition: all 0.3s;
    font-weight: 500;
}

.sidebar-nav li a i {
    margin-right: 12px;
    font-size: 18px;
    width: 24px;
    text-align: center;
    color: #5d5fef;
}

.sidebar-nav li a:hover,
.sidebar-nav li.active a {
    background-color: #5d5fef;
    color: white;
}

.sidebar-nav li a:hover i,
.sidebar-nav li.active a i {
    color: white;
}

.logout-link a {
    color: #ef476f;
}

.logout-link a:hover {
    background-color: #ef476f;
    color: white;
}

.logout-link a:hover i {
    color: white;
}

/* Responsive Styles */
@media screen and (max-width: 768px) {
    .sidebar {
        width: 80px;
        overflow: hidden;
    }
    
    .sidebar-header h3,
    .user-name,
    .user-email,
    .sidebar-nav li a span {
        display: none;
    }
    
    .sidebar-nav li a {
        justify-content: center;
        padding: 15px;
    }
    
    .sidebar-nav li a i {
        margin-right: 0;
        font-size: 1.2rem;
    }
    
    .sidebar-user img {
        width: 50px;
        height: 50px;
    }
}

/* Mobile Toggle Button (add this to your main content) */
.mobile-toggle {
    display: none;
    position: fixed;
    top: 15px;
    left: 15px;
    z-index: 101;
    background: #5d5fef;
    color: white;
    border: none;
    border-radius: 5px;
    padding: 8px 12px;
    font-size: 1.2rem;
    cursor: pointer;
}

@media screen and (max-width: 768px) {
    .mobile-toggle {
        display: block;
    }
}
</style>

		 <!-- Main Content -->
        <div class="main-content">
            <div class="page-header">
                <h1 class="page-title">Patient Dashboard</h1>
                <div class="current-date" id="currentDate"></div>
            </div>

            <!-- Stats Cards -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-card-header">
                        <div class="stat-icon icon-primary">
                            <i class="fas fa-calendar-plus"></i>
                        </div>
                        <div>
                            <div class="stat-title">New Consultation</div>
                            <div class="stat-value">Book Now</div>
                        </div>
                    </div>
                    <div class="stat-card-content">Schedule a neurological evaluation with our specialists</div>
                    <a href="/patient/appointments/new" class="stat-card-action">Schedule</a>
                </div>

                <div class="stat-card">
                    <div class="stat-card-header">
                        <div class="stat-icon icon-success">
                            <i class="fas fa-calendar-check"></i>
                        </div>
                        <div>
                            <div class="stat-title">Upcoming Consultations</div>
                            <div class="stat-value"><%= ((List<Appointment>)request.getAttribute("appointments")).size() %></div>
                        </div>
                    </div>
                    <div class="stat-card-content">View or manage your scheduled neurological consultations</div>
                    <a href="/patient/appointments" class="stat-card-action">View All</a>
                </div>

                <div class="stat-card">
                    <div class="stat-card-header">
                        <div class="stat-icon icon-accent">
                            <i class="fas fa-user-md"></i>
                        </div>
                        <div>
                            <div class="stat-title">Specialists</div>
                            <div class="stat-value">Available</div>
                        </div>
                    </div>
                    <div class="stat-card-content">Our team of neurological specialists is ready to help</div>
                    <a href="/teams" class="stat-card-action">Meet Team</a>
                </div>
            </div>

            <!-- Upcoming Appointments Section -->
            <div class="appointments-section">
                <div class="section-header">
                    <h2 class="section-title">Upcoming Neurological Consultations</h2>
                    <a href="/patient/appointments" class="view-all">View All</a>
                </div>

                <table class="appointments-table">
                    <thead>
                        <tr>
                            <th>Date & Time</th>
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
                            <td>Dr. <%=doctor.getFirstName()%> <%=doctor.getLastName()%></td>
                            <td>
                                <div class="appointment-actions">
                                    <form method="post" action="${pageContext.request.contextPath}/patient/appointments">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="appointmentId" value="<%=appointment.getAppointmentId()%>">
                                        <button type="submit" class="appointment-action cancel" onclick="return confirm('Are you sure you want to cancel this consultation?');">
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

    <script>
        // Display current date
        const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
        document.getElementById('currentDate').textContent = new Date().toLocaleDateString('en-US', options);
    </script>
</body>
</html>
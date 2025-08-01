<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.neuroCare.model.*"%>
<%@ page import="com.neuroCare.service.*"%>
<%@ page import="java.util.List"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - NeuroCare</title>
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
        
        .dashboard-container {
            display: flex;
            min-height: 100vh;
        }
        
        .main-content {
            flex: 1;
            margin-left: 250px;
            transition: all 0.3s;
        }
        
        .dashboard-content {
            padding: 30px;
        }
        
        .content-section {
            background-color: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }
        
        .section-title {
            font-size: 22px;
            color: var(--dark);
            margin-bottom: 20px;
            font-weight: 600;
            display: flex;
            align-items: center;
        }
        
        .section-title i {
            margin-right: 10px;
            color: var(--primary);
        }
        
        /* Appointments Table */
        .table-container {
            width: 100%;
            overflow-x: auto;
            border-radius: 8px;
        }
        
        .data-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 800px;
        }
        
        .data-table th {
            text-align: left;
            padding: 15px;
            background-color: #f8f9fa;
            color: #666;
            font-weight: 500;
            border-bottom: 2px solid #eee;
        }
        
        .data-table td {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }
        
        .data-table tr:hover {
            background-color: #f9f9ff;
        }
        
        .appointment-actions {
            display: flex;
            gap: 10px;
        }
        
        .appointment-action {
            background: none;
            border: none;
            cursor: pointer;
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 14px;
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
        
        /* Quick Stats */
        .quick-stats {
            display: flex;
/*             grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); */
justify-content: space-between;
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            border-radius: 10px;
            min-width:300px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
        }
        
        .stat-title {
            font-size: 14px;
            color: #666;
            margin-bottom: 10px;
        }
        
        .stat-value {
            font-size: 24px;
            font-weight: 600;
            color: var(--dark);
        }
        
        .stat-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 15px;
            color: white;
            font-size: 18px;
        }
        
        .icon-patients {
            background-color: var(--primary);
        }
        
        .icon-doctors {
            background-color: var(--accent);
        }
        
        .icon-appointments {
            background-color: var(--success);
        }
        
        /* Responsive */
        @media (max-width: 992px) {
            .quick-stats {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        
        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
            }
            
            .quick-stats {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <%@ include file="admin-sidebar.jsp"%>
        
        <main class="main-content">
<%--             <%@ include file="admin-nav.jsp"%>
 --%>            
            <div class="dashboard-content">
                <section class="content-section">
                    <h1 class="section-title"><i class="fas fa-brain"></i> NeuroCare Admin Dashboard</h1>
                    
                    <!-- Quick Stats -->
                    <div class="quick-stats">
                        <div class="stat-card">
                            <div class="stat-icon icon-patients">
                                <i class="fas fa-user-injured"></i>
                            </div>
                            <div class="stat-title">Total Patients</div>
                            <div class="stat-value">
                                <c:set var="totalPatients" value="0" />
                                <c:forEach var="user" items="${users}">
                                    <c:if test="${user.role == 'patient'}">
                                        <c:set var="totalPatients" value="${totalPatients + 1}" />
                                    </c:if>
                                </c:forEach>
                                ${totalPatients}
                            </div>
                        </div>
                        
                        <div class="stat-card">
                            <div class="stat-icon icon-doctors">
                                <i class="fas fa-user-md"></i>
                            </div>
                            <div class="stat-title">Neurology Specialists</div>
                            <div class="stat-value">
                                <c:set var="totalDoctors" value="0" />
                                <c:forEach var="doctor" items="${doctors}">
                                    <c:set var="totalDoctors" value="${totalDoctors + 1}" />
                                </c:forEach>
                                ${totalDoctors}
                            </div>
                        </div>
                        
                        <div class="stat-card">
                            <div class="stat-icon icon-appointments">
                                <i class="fas fa-calendar-check"></i>
                            </div>
                            <div class="stat-title">Upcoming Consultations</div>
                            <div class="stat-value">
                                <c:set var="totalAppointments" value="0" />
                                <c:forEach var="appointment" items="${appointments}">
                                    <c:set var="totalAppointments" value="${totalAppointments + 1}" />
                                </c:forEach>
                                ${totalAppointments}
                            </div>
                        </div>
                    </div>
                    
                    <!-- Appointments Table -->
                    <h2 class="section-title"><i class="fas fa-calendar-alt"></i> Recent Neurological Consultations</h2>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Patient</th>
                                    <th>Email</th>
                                    <th>Phone</th>
                                    <th>Neurologist</th>
                                    <th>Date</th>
                                    <th>Time</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
                                if (appointments != null) {
                                    for (Appointment appointment : appointments) {
                                        Doctor doctor = DoctorService.getDoctorById(appointment.getDoctorId());
                                        User patient = UserService.getUserById(appointment.getPatientId());
                                %>
                                <tr>
                                    <td><%=patient.getFirstName()%> <%=patient.getLastName()%></td>
                                    <td><%=patient.getEmail()%></td>
                                    <td><%=patient.getPhone()%></td>
                                    <td>Dr. <%=doctor.getFirstName()%> <%=doctor.getLastName()%></td>
                                    <td><%=appointment.getAppointmentDate()%></td>
                                    <td><%=appointment.getAppointmentTime()%></td>
                                    <td>
                                        <div class="appointment-actions">
                                            <form method="post"
                                                action="${pageContext.request.contextPath}/admin/appointments">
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
                </section>
            </div>
        </main>
    </div>
</body>
</html>
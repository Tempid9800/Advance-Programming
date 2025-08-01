<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List" %>
<%@ page import="com.neuroCare.model.Doctor" %>
<%@ page import="com.neuroCare.model.User" %>
<%@ page import="com.neuroCare.model.Appointment" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit \ Appointment</title>

<link rel="stylesheet" href="../../styles/global.css" />
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Poppins", sans-serif;
    text-decoration: none;
}

body {
    background-color: #f5f6fa;
    color: #333;
}

/* Dashboard Container */
.dashboard-container {
    display: flex;
    min-height: 100vh;
}

/* Main Content Area */
.main-content {
    flex: 1;
    margin-left: 250px;
    transition: all 0.3s;
}

/* Dashboard Content */
.dashboard-content {
    padding: 20px;
    margin-top: 70px; /* Add margin to account for fixed navbar */
}

.content-section {
    margin-bottom: 30px;
    background-color: #fff;
    border-radius: 8px;
    padding: 20px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.content-section h1 {
    color: #1a365d;
    margin-bottom: 20px;
    font-weight: 600;
}

/* Form Styles */
form {
    max-width: 800px;
    margin: 0 auto;
    background-color: #fff;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

h1 {
    text-align: center;
    margin-bottom: 30px;
    color: #2c3e50;
}

.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
    color: #2c3e50;
}

.required::after {
    content: " *";
    color: #e74c3c;
}

input, textarea, select {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 5px;
    font-size: 16px;
    transition: border 0.3s;
}

input:focus, textarea:focus, select:focus {
    outline: none;
    border-color: #3498db;
    box-shadow: 0 0 5px rgba(52, 152, 219, 0.5);
}

textarea {
    resize: vertical;
    min-height: 100px;
}

input[type="submit"] {
    background-color: #2c3e50;
    color: white;
    border: none;
    padding: 14px 20px;
    cursor: pointer;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 1px;
    transition: background-color 0.3s;
}

input[type="submit"]:hover {
    background-color: #1a252f;
}

.form-row {
    display: flex;
    gap: 20px;
}

.form-row .form-group {
    flex: 1;
}

.hint {
    font-size: 14px;
    color: #7f8c8d;
    margin-top: 5px;
}

@media (max-width: 768px) {
    .form-row {
        flex-direction: column;
        gap: 0;
    }
    .main-content {
        margin-left: 0;
    }
}
</style>
</head>
<body>
    <div class="dashboard-container">
        <%@ include file="admin-sidebar.jsp"%>

        <main class="main-content">
            <%@ include file="admin-nav.jsp"%>


<%
    List<Doctor> doctorList = (List<Doctor>) request.getAttribute("doctorList");
    List<User> patientList = (List<User>) request.getAttribute("patientList");
    Appointment appointment = (Appointment) request.getAttribute("appointment");

    // Pre-fill values
    int selectedDoctorId = appointment != null ? appointment.getDoctorId() : 0;
    int selectedUserId = appointment != null ? appointment.getPatientId() : 0;
    String appointmentDate = appointment != null ? appointment.getAppointmentDate().toString() : "";
    String appointmentTime = appointment != null ? appointment.getAppointmentTime().toString() : "";
    String patientDescription = appointment != null ? appointment.getPatientDescription() : "";
    String doctorPrescription = appointment != null ? appointment.getDoctorPrescription() : "";
    String status = appointment != null ? appointment.getStatus() : "";
    int appointmentId = appointment != null ? appointment.getAppointmentId() : 0;
%>
            <div class="dashboard-content">
               
<form action="/admin/appointments/update/<%= appointmentId %>" method="post">
    <h1>Edit Appointment</h1>


    <div class="form-row">
        <div class="form-group">
            <label for="user_id" class="required">Patient</label>
            <select id="user_id" name="user_id" required>
                <option value="">Select Patient</option>
                <%
                    if (patientList != null) {
                        for (User user : patientList) {
                            String selected = user.getUserId() == selectedUserId ? "selected" : "";
                %>
                    <option value="<%= user.getUserId() %>" <%= selected %>>
                        <%= user.getFullName() %> (<%= user.getEmail() %>)
                    </option>
                <%
                        }
                    }
                %>
            </select>
        </div>

        <div class="form-group">
            <label for="doctor_id" class="required">Doctor</label>
            <select id="doctor_id" name="doctor_id" required>
                <option value="">Select Doctor</option>
                <%
                    if (doctorList != null) {
                        for (Doctor doc : doctorList) {
                            String selected = doc.getDoctorId() == selectedDoctorId ? "selected" : "";
                %>
                    <option value="<%= doc.getDoctorId() %>" <%= selected %>>
                         <%= doc.getFirstName() + doc.getLastName() %> (<%= doc.getSpecialization() %>)
                    </option>
                <%
                        }
                    }
                %>
            </select>
        </div>
    </div>

    <div class="form-row">
        <div class="form-group">
            <label for="appointment_date" class="required">Appointment Date</label>
            <input type="date" id="appointment_date" name="appointment_date" value="<%= appointmentDate %>" required>
        </div>
        <div class="form-group">
            <label for="appointment_time" class="required">Appointment Time</label>
            <input type="time" id="appointment_time" name="appointment_time"
                   value="<%= appointmentTime.length() >= 5 ? appointmentTime.substring(0,5) : "" %>" required>
        </div>
    </div>

    <div class="form-group">
        <label for="status" class="required">Status</label>
        <select id="status" name="status" required>
            <option value="">Select Status</option>
            <option value="pending" <%= "pending".equals(status) ? "selected" : "" %>>Pending</option>
            <option value="confirmed" <%= "confirmed".equals(status) ? "selected" : "" %>>Confirmed</option>
            <option value="completed" <%= "completed".equals(status) ? "selected" : "" %>>Completed</option>
            <option value="cancelled" <%= "cancelled".equals(status) ? "selected" : "" %>>Cancelled</option>
        </select>
    </div>

    <div class="form-group">
        <label for="patient_description">Patient Description</label>
        <textarea id="patient_description" name="patient_description" placeholder="Enter patient's symptoms or concerns"><%= patientDescription %></textarea>
    </div>

    <div class="form-group">
        <label for="doctor_prescription">Doctor's Prescription</label>
        <textarea id="doctor_prescription" name="doctor_prescription" placeholder="Enter doctor's prescription notes"><%= doctorPrescription %></textarea>
        <div class="hint">This can be filled after the appointment</div>
    </div>

    <div class="form-group">
        <input type="submit" value="Update Appointment">
    </div>
</form>
            </div>
        </main>
    </div>
</body>
</html>
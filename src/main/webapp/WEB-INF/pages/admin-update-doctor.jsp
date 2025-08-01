<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Update Doctor</title>
<link rel="stylesheet" href="../../styles/global.css" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Poppins", sans-serif;
}

body {
    background-color: #f5f6fa;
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
    padding: 20px;
    margin-top: 70px;
}

.content-section {
    margin-bottom: 30px;
    background-color: #fff;
    border-radius: 8px;
    padding: 20px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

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

input[type="file"] {
    padding: 10px;
    background-color: #f9f9f9;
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

.current-image {
    margin-top: 10px;
    padding: 8px;
    background-color: #f5f5f5;
    border-radius: 4px;
    font-size: 14px;
}

.current-image img {
    max-width: 100px;
    max-height: 100px;
    display: block;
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

            <div class="content-section">
                <h1>Update Doctor</h1>
                <form action="/admin/doctor/update/${doctor.doctorId}" method="post" enctype="multipart/form-data">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="first_name" class="required">First Name</label> 
                            <input type="text" id="first_name" name="first_name" 
                                   value="${doctor.firstName}" required>
                        </div>
                        <div class="form-group">
                            <label for="last_name" class="required">Last Name</label> 
                            <input type="text" id="last_name" name="last_name" 
                                   value="${doctor.lastName}" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="email" class="required">Email</label> 
                        <input type="email" id="email" name="email" 
                               value="${doctor.email}" required>
                        <div class="hint">This will be used as your unique identifier</div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="phone">Phone Number</label> 
                            <input type="tel" id="phone" name="phone" 
                                   value="${doctor.phone}">
                        </div>
                        <div class="form-group">
                            <label for="specialization" class="required">Specialization</label>
                            <select id="specialization" name="specialization" required>
                                <option value="">Select Specialization</option>
                                <c:forEach items="${specializations}" var="spec">
                                    <option value="${spec}" ${doctor.specialization eq spec ? 'selected' : ''}>
                                        ${spec}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="address">Address</label> 
                        <input type="text" id="address" name="address" 
                               value="${doctor.address}">
                    </div>

                    <div class="form-group">
                        <label for="qualifications">Qualifications</label>
                        <textarea id="qualifications" name="qualifications">${doctor.qualifications}</textarea>
                        <div class="hint">List your degrees, certifications, and relevant experience</div>
                    </div>

                    <div class="form-group">
                        <label for="consultationFee" class="required">Consultation Fee</label> 
                       <input type="number" id="consultationFee" name="consultationFee"
   value="${doctor.consultationFee}" min="1" required>
                        <div class="hint">Enter amount in dollars</div>
                    </div>

                    <div class="form-group">
    <label for="profile_image">Profile Image</label> 
    <input type="file" id="profile_image" name="profile_image" accept="image/*">
    <c:if test="${not empty doctor.profileImage}">
        <div class="current-image">
            Current Image: ${doctor.profileImage}
            <img src="/images/${doctor.profileImage}" alt="Current Profile Image">
        </div>
    </c:if>
</div>

                    <div class="form-group">
                        <input type="submit" value="Update Doctor">
                    </div>
                </form>
            </div>
        </main>
    </div>
</body>
</html>
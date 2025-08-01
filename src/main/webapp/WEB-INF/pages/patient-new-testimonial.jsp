<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Give Testimonial - Neuro Care</title>
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/styles/global.css" />
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
<style>
body {
    margin: 0;
    font-family: "Poppins", sans-serif;
    background-color: #f5f6fa;
}

.portal-container {
    display: flex;
    min-height: 100vh;
}

/* Main content styles */
.main-content {
    flex: 1;
    margin-left: 250px;
    padding: 20px;
}

.page-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
}

.page-title {
    font-size: 24px;
    font-weight: 600;
    color: #2d3748;
}

/* Testimonial form styles */
.testimonial-container {
    background-color: white;
    border-radius: 8px;
    padding: 25px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    max-width: 1000px;
    margin: 0 auto;
}

.form-section {
    margin-bottom: 25px;
}

.section-title {
    font-size: 18px;
    font-weight: 600;
    color: #2d3748;
    margin-bottom: 15px;
    padding-bottom: 10px;
    border-bottom: 1px solid #e2e8f0;
}

.form-row {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    margin-bottom: 20px;
}

.form-group {
    flex: 1;
    min-width: 250px;
}

.form-label {
    display: block;
    margin-bottom: 8px;
    font-weight: 500;
    color: #4a5568;
}

.form-control {
    width: 95%;
    padding: 10px 15px;
    border: 1px solid #e2e8f0;
    border-radius: 5px;
    font-size: 14px;
    transition: border-color 0.3s;
}

.form-control:focus {
    border-color: #4299e1;
    outline: none;
}

textarea.form-control {
    min-height: 150px;
     max-height: 500px;
    resize: vertical;
}

.rating-container {
    display: flex;
    align-items: center;
    gap: 10px;
}

.stars {
    display: flex;
    gap: 5px;
}

.star {
    color: #e2e8f0;
    font-size: 24px;
    cursor: pointer;
    transition: color 0.2s;
}

.star.selected {
    color: #fbbf24;
}

.form-actions {
    margin-top: 30px;
    display: flex;
    justify-content: flex-end;
    gap: 15px;
}

.btn {
    padding: 10px 20px;
    border-radius: 5px;
    font-size: 14px;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.3s;
}

.btn-cancel {
    background-color: white;
    color: #4a5568;
    border: 1px solid #e2e8f0;
}

.btn-cancel:hover {
    background-color: #f7fafc;
}

.btn-primary {
    background-color: #4299e1;
    color: white;
    border: none;
}

.btn-primary:hover {
    background-color: #3182ce;
}

/* Mobile responsiveness */
@media (max-width: 768px) {
    .portal-container {
        flex-direction: column;
    }
    .sidebar {
        width: 100%;
        height: auto;
        position: relative;
    }
    .main-content {
        margin-left: 0;
    }
    .form-group {
        width: 100%;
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
        <li ><a href="/patient/dashboard"> 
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
        <li  class="active"><a href="/patient/testimonial"> 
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
                <h1 class="page-title">Share Your Experience</h1>
            </div>

            <div class="testimonial-container">
                <form id="testimonialForm" action="${pageContext.request.contextPath}/patient/testimonial"
                    method="post"  onsubmit="return showSuccessAlert();">
                    <div class="form-section">
                        <h3 class="section-title">Your Feedback</h3>

                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Rating</label>
                                <select class="form-control" id="rating" name="rating" required>
                                    <option value="">Select your rating</option>
                                    <option value="5">5 Stars - Excellent</option>
                                    <option value="4">4 Stars - Very Good</option>
                                    <option value="3">3 Stars - Good</option>
                                    <option value="2">2 Stars - Fair</option>
                                    <option value="1">1 Star - Poor</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Your Testimonial</label>
                                <textarea class="form-control" name="feedback" id="feedback"
                                    placeholder="Share your experience with our dental clinic..." required></textarea>
                            </div>
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="button" class="btn btn-cancel">Cancel</button>
                        <button type="submit" class="btn btn-primary">Submit Testimonial</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

</body>
<script>
function showSuccessAlert() {
    alert('Testimonial added successfully!');
    return true; // Allow the form to submit
}

</script>


</html>
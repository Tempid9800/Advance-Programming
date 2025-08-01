<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>My Profile - Neuro Care</title>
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

/* Profile styles */
.profile-container {
	display: grid;
	grid-template-columns: 1fr 2fr;
	gap: 20px;
}

.profile-card {
	background-color: white;
	border-radius: 8px;
	box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
	padding: 25px;
}

.profile-header {
	display: flex;
	flex-direction: column;
	align-items: center;
	margin-bottom: 20px;
}

.profile-avatar-container {
	position: relative;
	width: 120px;
	height: 120px;
	margin-bottom: 15px;
}

.profile-avatar {
	width: 100%;
	height: 100%;
	border-radius: 50%;
	background-color: #4299e1;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 48px;
	color: white;
}

.profile-avatar-edit {
	position: absolute;
	right: 0;
	bottom: 0;
	width: 35px;
	height: 35px;
	background-color: #4299e1;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	cursor: pointer;
	color: white;
	font-size: 14px;
	border: 2px solid white;
}

.profile-info h2 {
	margin-bottom: 0;
	text-align: center;
	color: #2d3748;
}

.profile-info p {
	text-align: center;
	color: #718096;
	margin-top: 5px;
}

.profile-stats {
	display: flex;
	justify-content: space-between;
	border-top: 1px solid #e2e8f0;
	padding-top: 20px;
	margin-top: 20px;
}

.stat-item {
	text-align: center;
}

.stat-value {
	font-size: 22px;
	font-weight: 600;
	color: #2d3748;
	margin-bottom: 5px;
}

.stat-label {
	font-size: 12px;
	color: #718096;
}

.section-title {
	font-size: 18px;
	font-weight: 600;
	color: #2d3748;
	margin-bottom: 20px;
	padding-bottom: 10px;
	border-bottom: 1px solid #e2e8f0;
}

.form-section {
	margin-bottom: 25px;
}

.form-row {
	display: flex;
	flex-wrap: wrap;
	gap: 30px;
	margin: 10px;
}

.form-group {
	flex: 1;
	min-width: 250px;
	padding: 0 10px;
	margin-bottom: 15px;
}

.form-label {
	display: block;
	margin-bottom: 8px;
	font-weight: 500;
	color: #4a5568;
}

.form-control {
	width: 100%;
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

.form-buttons {
	display: flex;
	justify-content: flex-end;
	margin-top: 20px;
}

.btn {
	padding: 10px 20px;
	border-radius: 5px;
	font-weight: 500;
	cursor: pointer;
	transition: all 0.3s;
	border: none;
}

.btn-primary {
	background-color: #4299e1;
	color: white;
}

.btn-primary:hover {
	background-color: #3182ce;
}

.btn-secondary {
	background-color: #e2e8f0;
	color: #4a5568;
	margin-right: 10px;
}

.btn-secondary:hover {
	background-color: #cbd5e0;
}

.medical-history {
	margin-top: 20px;
}

.history-item {
	margin-bottom: 15px;
}

.history-label {
	display: flex;
	align-items: center;
	margin-bottom: 5px;
}

.history-label input {
	margin-right: 10px;
}

.alerts-section {
	margin-top: 20px;
}

.alert-item {
	display: flex;
	align-items: center;
	padding: 10px 15px;
	background-color: #f8f9fa;
	border-radius: 5px;
	margin-bottom: 10px;
}

.alert-icon {
	margin-right: 10px;
	color: #4299e1;
}

.alert-text {
	flex: 1;
}

.alert-toggle {
	position: relative;
	display: inline-block;
	width: 40px;
	height: 20px;
}

.alert-toggle input {
	opacity: 0;
	width: 0;
	height: 0;
}

.slider {
	position: absolute;
	cursor: pointer;
	top: 0;
	left: 0;
	right: 0;
	bottom: 0;
	background-color: #cbd5e0;
	transition: 0.4s;
	border-radius: 20px;
}

.slider:before {
	position: absolute;
	content: "";
	height: 16px;
	width: 16px;
	left: 2px;
	bottom: 2px;
	background-color: white;
	transition: 0.4s;
	border-radius: 50%;
}

input:checked+.slider {
	background-color: #4299e1;
}

input:checked+.slider:before {
	transform: translateX(20px);
}

/* Mobile responsiveness */
@media ( max-width : 768px) {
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
	.profile-container {
		grid-template-columns: 1fr;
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
					style="border-radius: 50%; object-fit: cover; aspect-ratio: 1; margin-bottom: 10px" />
				<div class="user-name"><%=request.getAttribute("first_name")%>
					<%=request.getAttribute("last_name")%>
				</div>
				<div class="user-email"><%=request.getAttribute("email")%></div>
			</div>

			<ul class="sidebar-nav">
				<li><a href="/patient/dashboard"> <i
						class="fas fa-home"></i> <span>Dashboard</span>
				</a></li>
				<li><a href="/patient/appointments"> <i
						class="fas fa-calendar-alt"></i> <span>My Appointments</span>
				</a></li>
				<li><a href="/patient/appointments/new"> <i
						class="fas fa-plus-circle"></i> <span>Book Appointment</span>
				</a></li>
				<li class=""><a href="/patient/testimonial"> <i
						class="fas fa-comment-medical"></i> <span>Give Testimonial</span>
				</a></li>
				<li class="active"><a href="/patient/profile">
						<i class="fas fa-user-circle"></i> <span>My Profile</span>
				</a></li>

				</br>
				</br>
				</br>
				</br>
				</br>
				</br>

				<li class="logout-link"><a href="/logout"> <i
						class="fas fa-sign-out-alt"></i> <span>Logout</span>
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
	box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
	transition: all 0.3s ease;
	overflow-y: auto;
	display: flex;
	flex-direction: column;
}

.sidebar-header {
	padding: 20px;
	text-align: center;
	border-bottom: 1px solid rgba(0, 0, 0, 0.1);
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
	border-bottom: 1px solid rgba(0, 0, 0, 0.1);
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

.sidebar-nav li a:hover, .sidebar-nav li.active a {
	background-color: #5d5fef;
	color: white;
}

.sidebar-nav li a:hover i, .sidebar-nav li.active a i {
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
	.sidebar-header h3, .user-name, .user-email, .sidebar-nav li a span {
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


			<div class="profile-container">
				<!-- Profile Card -->
				<div class="profile-card">
					<div class="profile-header">
						<div>
							<img
								src="${pageContext.request.contextPath}/images/<%=request.getAttribute("profile_image")%>"
								width="200" height="200"
								style="border-radius: 50%; object-fit: cover; aspect-ratio: 1;" />
						</div>
						<div class="profile-info">
							<h2><%=request.getAttribute("first_name")%>
								<%=request.getAttribute("last_name")%></h2>
							<p><%=request.getAttribute("email")%></p>
						</div>
					</div>

					<div class="profile-stats">

						<div class="stat-item">
							<div class="stat-value"><%=request.getAttribute("address")%></div>
							<div class="stat-label">Address</div>
						</div>
						<div class="stat-item">
							<div class="stat-value"><%=request.getAttribute("created_at")%></div>
							<div class="stat-label">Member Since</div>
						</div>
					</div>
				</div>

				<!-- Profile Edit Form -->
				<div class="profile-card">
					<h3 class="section-title">My profile</h3>
					<form id="profileForm"
						action="${pageContext.request.contextPath}/patient/profile"
						method="post" enctype="multipart/form-data"
						onsubmit="return showSuccessAlert();">

						<div class="form-section">
							<div class="form-row">
								<div class="form-group">
									<label class="form-label" for="firstName">First Name</label> <input
										type="text" class="form-control" id="firstName"
										name="first_name"
										value="<%=(request.getAttribute("first_name") != null) ? request.getAttribute("first_name") : ""%>"
										required />
								</div>
								<div class="form-group">
									<label class="form-label" for="lastName">Last Name</label> <input
										type="text" class="form-control" id="lastName"
										name="last_name"
										value="<%=(request.getAttribute("last_name") != null) ? request.getAttribute("last_name") : ""%>"
										required />
								</div>
							</div>
							<div class="form-row">
								<div class="form-group">
									<label class="form-label" for="email">Email</label> <input
										type="email" class="form-control" id="email" name="email"
										value="<%=(request.getAttribute("email") != null) ? request.getAttribute("email") : ""%>"
										required />
								</div>
								<div class="form-group">
									<label class="form-label" for="phone">Phone Number</label> <input
										type="text" class="form-control" id="phone"
										name="phone_number"
										value="<%=(request.getAttribute("phone_number") != null) ? request.getAttribute("phone_number") : ""%>"
										required />
								</div>
							</div>
							<div class="form-row">
								<div class="form-group">
									<label class="form-label" for="address">Address</label> <input
										type="text" class="form-control" id="address" name="address"
										value="<%=(request.getAttribute("address") != null) ? request.getAttribute("address") : ""%>"
										required />
								</div>
							</div>
						</div>

						<div class="form-row">
							<div class="form-group">
								<label class="form-label" for="profileImage">Profile
									Image</label> <input type="file" class="form-control" id="profileImage"
									name="profile_image" accept="image/*" />
								<%
								String profileImage = (String) request.getAttribute("profile_image");
								if (profileImage != null && !profileImage.isEmpty()) {
								%>

								<%
								}
								%>
								<small class="form-text text-muted">Upload a profile
									picture (optional)</small>
							</div>
						</div>

						<div class="form-buttons">
							<button type="button" class="btn btn-secondary">Cancel</button>
							<button type="submit" class="btn btn-primary">Save
								Changes</button>
						</div>
					</form>
				</div>

				<div class="profile-card">
					<h3 class="section-title">Change password</h3>
					<form id="profileForm"
						action="${pageContext.request.contextPath}/patient/change-password"
						method="post">
						<div class="form-section">
							<div class="form-row">
								<div class="form-group">
									<label class="form-label" for="current_password">Current
										password</label> <input type="text" class="form-control"
										name="current_password" required />
								</div>
								<div class="form-group">
									<label class="form-label" for="new_password">New
										password</label> <input type="text" class="form-control"
										name="new_password" required />
								</div>

							</div>

						</div>



						<div class="form-buttons">
							<button type="button" class="btn btn-secondary">Cancel</button>
							<button type="submit" class="btn btn-primary">Update</button>
						</div>
					</form>
				</div>

			</div>
		</div>
	</div>

	<script>
		document
				.addEventListener(
						"DOMContentLoaded",
						function() {
							// Set current date
							const currentDateElement = document
									.getElementById("currentDate");
							const options = {
								weekday : "long",
								year : "numeric",
								month : "long",
								day : "numeric",
							};
							const today = new Date();
							currentDateElement.textContent = today
									.toLocaleDateString("en-US", options);

							// Profile form submission
							const profileForm = document
									.getElementById("profileForm");
							profileForm.addEventListener("submit", function(e) {
								e.preventDefault();

								// In a real application, you would submit the form data to a server here
								// For demo purposes, we'll 
		just show an alert
								alert("Profile updated successfully!");
							});

							// Profile picture change
							const avatarEdit = document
									.querySelector(".profile-avatar-edit");
							avatarEdit
									.addEventListener(
											"click",
											function() {
												// In a real application, you would open a file picker here
												alert("This would open a file picker to change your profile picture.");
											});
						});
		
		
		function showSuccessAlert() {
		    alert('Profile updated successfully!');
		    return true; // Allow the form to submit
		}

	</script>
</body>
</html>


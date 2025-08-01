<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NeuroCare Clinic | Patient Registration</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f5f5f5;
            color: #333;
            line-height: 1.6;
        }
        
        .registration-container {
            display: flex;
            width: 100%;
            min-height: 100vh;
        }
        
        /* Sticky left panel matching login page */
        .registration-left {
            flex: 1;
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), 
                        url('https://images.unsplash.com/photo-1631815588090-d4bfec5b1ccb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80') no-repeat center center/cover;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 0 60px;
            color: white;
            position: sticky;
            top: 0;
            height: 100vh;
            overflow: hidden;
        }
        
        .registration-left::after {
            content: '';
            position: absolute;
            top: -50px;
            right: -50px;
            width: 200px;
            height: 200px;
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }
        
        .registration-left::before {
            content: '';
            position: absolute;
            bottom: -100px;
            left: -100px;
            width: 300px;
            height: 300px;
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }
        
        .logo {
            display: flex;
            align-items: center;
            margin-bottom: 40px;
            position: relative;
            z-index: 1;
        }
        
        .logo img {
            height: 50px;
            margin-right: 10px;
        }
        
        .logo h1 {
            color: white;
            font-size: 24px;
            font-weight: 700;
        }
        
        .logo span {
            color: var(--secondary);
        }
        
        .registration-content {
            max-width: 500px;
            position: relative;
            z-index: 1;
        }
        
        .registration-content h2 {
            font-size: 36px;
            margin-bottom: 20px;
            font-weight: 700;
        }
        
        .registration-content p {
            font-size: 16px;
            margin-bottom: 30px;
            opacity: 0.9;
        }
        
        .features {
            margin-top: 40px;
        }
        
        .feature-item {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .feature-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            flex-shrink: 0;
        }
        
        .feature-text h4 {
            font-size: 18px;
            margin-bottom: 5px;
        }
        
        .feature-text p {
            font-size: 14px;
            margin: 0;
            opacity: 0.8;
        }
        
        /* Scrollable registration form */
        .registration-right {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
            background-color: white;
            overflow-y: auto;
        }
        
        .registration-form-container {
            max-width: 600px;
            width: 100%;
            padding: 20px 0;
        }
        
        .registration-form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .registration-form-header h2 {
            font-size: 28px;
            color: var(--dark);
            margin-bottom: 10px;
        }
        
        .registration-form-header p {
            color: #666;
        }
        
        #registrationForm {
            background-color: white;
        }
        
        .form-section {
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }
        
        .section-title {
            font-size: 20px;
            color: var(--dark);
            margin-bottom: 20px;
            font-weight: 600;
        }
        
        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .form-row .form-group {
            flex: 1;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #555;
        }
        
        .form-group label.required:after {
            content: " *";
            color: var(--danger);
        }
        
        .input-container {
            position: relative;
        }
        
        .input-container input,
        .input-container textarea,
        .input-container select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-family: 'Poppins', sans-serif;
            font-size: 16px;
            transition: all 0.3s;
        }
        
        .input-container input:focus,
        .input-container textarea:focus,
        .input-container select:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(93, 95, 239, 0.2);
        }
        
        .input-error {
            color: var(--danger);
            font-size: 13px;
            margin-top: 5px;
            display: none;
        }
        
        .file-input-container {
            border: 1px dashed #ddd;
            padding: 20px;
            text-align: center;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .file-input-container:hover {
            border-color: var(--primary);
            background-color: rgba(93, 95, 239, 0.05);
        }
        
        .file-input-label {
            display: block;
            cursor: pointer;
            color: var(--primary);
            font-weight: 500;
        }
        
        .file-input-label i {
            font-size: 24px;
            display: block;
            margin-bottom: 10px;
        }
        
        .file-input-container input[type="file"] {
            display: none;
        }
        
        .preview-container {
            margin-top: 15px;
            display: none;
        }
        
        .image-preview {
            max-width: 150px;
            max-height: 150px;
            border-radius: 5px;
        }
        
        .btn-submit {
            display: inline-block;
            padding: 12px 25px;
            background-color: var(--primary);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            font-size: 16px;
            font-weight: 500;
            transition: all 0.3s;
            width: 100%;
            margin-top: 20px;
        }
        
        .btn-submit:hover {
            background-color: var(--primary-dark);
            transform: translateY(-2px);
        }
        
        .form-footer {
            text-align: center;
            margin-top: 20px;
            color: #666;
        }
        
        .form-footer a {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
        }
        
        .form-footer a:hover {
            text-decoration: underline;
        }
   
        @keyframes wave {
            0% { background-position-x: 0; }
            100% { background-position-x: 1200px; }
        }
        
        /* Responsive Styles */
        @media (max-width: 992px) {
            .registration-container {
                flex-direction: column;
            }
            
            .registration-left {
                position: relative;
                height: auto;
                padding: 40px;
                text-align: center;
            }
            
            .registration-content {
                max-width: 100%;
            }
            
            .features {
                display: flex;
                flex-wrap: wrap;
                justify-content: center;
                gap: 20px;
            }
            
            .feature-item {
                flex: 1 0 calc(50% - 20px);
                max-width: calc(50% - 20px);
            }
            
            .registration-right {
                padding: 30px;
            }
        }
        
        @media (max-width: 768px) {
            .registration-left {
                padding: 30px;
            }
            
            .registration-content h2 {
                font-size: 28px;
            }
            
            .feature-item {
                flex: 1 0 100%;
                max-width: 100%;
            }
            
            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }
        
        @media (max-width: 576px) {
            .registration-left, .registration-right {
                padding: 20px;
            }
            
            .logo h1 {
                font-size: 20px;
            }
            
            .registration-content h2 {
                font-size: 24px;
            }
            
            .registration-form-header h2 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <div class="registration-container">
        <!-- Sticky Left Side with Branding (matches login page) -->
        <div class="registration-left">
            <div class="brain-wave"></div>
            <div class="logo">
                <h1>Neuro<span>Care</span></h1>
            </div>
            
            <div class="registration-content">
                <h2>Join Our Neurology Care Network</h2>
                <p>Get world-class treatment for neurological conditions from leading specialists in your area.</p>
                
                <div class="features">
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-brain"></i>
                        </div>
                        <div class="feature-text">
                            <h4>Advanced Neurological Care</h4>
                            <p>Specialized treatments for Parkinson's, Alzheimer's, epilepsy and more</p>
                        </div>
                    </div>
                    
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-user-md"></i>
                        </div>
                        <div class="feature-text">
                            <h4>Top Specialists</h4>
                            <p>Access the best neurologists and neurosurgeons in your state</p>
                        </div>
                    </div>
                    
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-calendar-check"></i>
                        </div>
                        <div class="feature-text">
                            <h4>Easy Appointment Booking</h4>
                            <p>Schedule consultations with leading experts in just a few clicks</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Scrollable Right Side with Registration Form -->
        <div class="registration-right">
            <div class="registration-form-container">
                <div class="registration-form-header">
                    <h2>Create Your Account</h2>
                    <p>Register to access our neurological care services</p>
                </div>
                
                <form id="registrationForm" action="register" method="post" enctype="multipart/form-data">
                    <div class="form-section" id="section1">
                        <h2 class="section-title">Personal Information</h2>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="firstName" class="required">First Name</label>
                                <div class="input-container">
                                    <input type="text" id="first_name" name="first_name" required>
                                    <div class="input-error" id="firstNameError">Please enter your first name</div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="lastName" class="required">Last Name</label>
                                <div class="input-container">
                                    <input type="text" id="last_name" name="last_name" required>
                                    <div class="input-error" id="lastNameError">Please enter your last name</div>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="dob" class="required">Date of Birth</label>
                            <div class="input-container">
                                <input type="date" id="dob" name="dob" required>
                                <div class="input-error" id="dobError">Please enter your date of birth</div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="profileImage">Profile Image</label>
                            <div class="file-input-container">
                                <label for="profileImage" class="file-input-label">
                                    <i class="fas fa-camera"></i>
                                    Choose a profile photo
                                </label>
                                <input type="file" id="profileImage" name="profile_image" accept="image/*">
                                
                                <div class="preview-container" id="imagePreviewContainer">
                                    <img src="#" alt="Profile preview" class="image-preview" id="imagePreview">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="form-section" id="section2">
                        <h2 class="section-title">Contact Information</h2>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="email" class="required">Email Address</label>
                                <div class="input-container">
                                    <input type="email" id="email" name="email" required>
                                    <div class="input-error" id="emailError">Please enter a valid email address</div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="phone" class="required">Phone Number</label>
                                <div class="input-container">
                                    <input type="text" id="phone" name="phone" placeholder="+977-9812345678" required>
                                    <div class="input-error" id="phoneError">Please enter a valid phone number</div>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="address" class="required">Address</label>
                            <div class="input-container">
                                <textarea id="address" name="address" rows="3" required></textarea>
                                <div class="input-error" id="addressError">Please enter your address</div>
                            </div>
                        </div>
                    </div>

                    <div class="form-section" id="section3">
                        <h2 class="section-title">Account Security</h2>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="password" class="required">Password</label>
                                <div class="input-container">
                                    <input type="password" id="password" name="password" minlength="8" required>
                                    <div class="input-error" id="passwordError">Password must be at least 8 characters</div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="confirmPassword" class="required">Confirm Password</label>
                                <div class="input-container">
                                    <input type="password" id="confirm_password" name="confirm_password" minlength="8" required>
                                    <div class="input-error" id="confirmPasswordError">Passwords do not match</div>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <div class="input-container" style="display: flex; align-items: center; margin-top: 20px;">
                                <input type="checkbox" id="terms" name="terms" style="width: auto; margin-right: 10px;" required>
                                <label for="terms" class="required" style="margin-bottom: 0;">I agree to the Terms of Service and Privacy Policy</label>
                            </div>
                            <div class="input-error" id="termsError">You must agree to the terms</div>
                        </div>
                    </div>

                    <div class="form-group">
                        <button type="submit" class="btn-submit">Complete Registration</button>
                    </div>

                    <div class="form-footer">
                        <span>Already have an account?</span> <a href="login">Sign in</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        // Image preview functionality
        const profileImage = document.getElementById('profileImage');
        const imagePreview = document.getElementById('imagePreview');
        const imagePreviewContainer = document.getElementById('imagePreviewContainer');
        
        profileImage.addEventListener('change', function() {
            const file = this.files[0];
            if (file) {
                const reader = new FileReader();
                
                reader.addEventListener('load', function() {
                    imagePreview.setAttribute('src', this.result);
                    imagePreviewContainer.style.display = 'block';
                });
                
                reader.readAsDataURL(file);
            }
        });
        
        // Form validation
        const form = document.getElementById('registrationForm');
        
        form.addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Reset errors
            document.querySelectorAll('.input-error').forEach(el => el.style.display = 'none');
            
            let isValid = true;
            
            // Validate first name
            if (!form.first_name.value.trim()) {
                document.getElementById('firstNameError').style.display = 'block';
                isValid = false;
            }
            
            // Validate last name
            if (!form.last_name.value.trim()) {
                document.getElementById('lastNameError').style.display = 'block';
                isValid = false;
            }
            
            // Validate date of birth
            if (!form.dob.value) {
                document.getElementById('dobError').style.display = 'block';
                isValid = false;
            }
            
            // Validate email
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(form.email.value)) {
                document.getElementById('emailError').style.display = 'block';
                isValid = false;
            }
            
            // Validate phone
            if (!form.phone.value.trim()) {
                document.getElementById('phoneError').style.display = 'block';
                isValid = false;
            }
            
            // Validate address
            if (!form.address.value.trim()) {
                document.getElementById('addressError').style.display = 'block';
                isValid = false;
            }
            
            // Validate password
            if (form.password.value.length < 8) {
                document.getElementById('passwordError').style.display = 'block';
                isValid = false;
            }
            
            // Validate confirm password
            if (form.password.value !== form.confirm_password.value) {
                document.getElementById('confirmPasswordError').style.display = 'block';
                isValid = false;
            }
            
            // Validate terms
            if (!form.terms.checked) {
                document.getElementById('termsError').style.display = 'block';
                isValid = false;
            }
            
            if (isValid) {
                // Form is valid, submit it
                alert('Registration completed successfully!');
                form.submit();
            }
        });
    </script>
</body>
</html>
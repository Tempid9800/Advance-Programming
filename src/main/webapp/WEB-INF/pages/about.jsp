<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About NeuroCare | Advanced Neurology Specialists</title>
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
        
        /* Navigation */
        nav {
            background-color: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 5%;
            max-width: 1400px;
            margin: 0 auto;
        }
        
        .logo {
            display: flex;
            align-items: center;
        }
        
        .logo img {
            height: 40px;
            margin-right: 10px;
        }
        
        .logo h1 {
            color: var(--dark);
            font-size: 22px;
            font-weight: 700;
        }
        
        .logo span {
            color: var(--primary);
        }
        
        .nav-links {
            display: flex;
            gap: 30px;
        }
        
        .nav-links a {
            color: var(--dark);
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }
        
        .nav-links a:hover {
            color: var(--primary);
        }
        
        .nav-links a.active {
            color: var(--primary);
            font-weight: 600;
        }
        
        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), 
                        url('https://images.unsplash.com/photo-1631815588090-d4bfec5b1ccb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80') no-repeat center center/cover;
            color: white;
            padding: 100px 5%;
            text-align: center;
        }
        
        .hero h1 {
            font-size: 48px;
            margin-bottom: 20px;
            font-weight: 700;
        }
        
        .hero p {
            font-size: 18px;
            max-width: 700px;
            margin: 0 auto 30px;
            opacity: 0.9;
        }
        
        /* Main Content */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 80px 5%;
            background-color: white;
        }
        
        .section {
            margin-bottom: 60px;
        }
        
        .section h2 {
            font-size: 32px;
            color: var(--primary);
            margin-bottom: 25px;
            position: relative;
            padding-bottom: 10px;
        }
        
        .section h2:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 3px;
            background-color: var(--secondary);
        }
        
        .section p {
            font-size: 16px;
            color: #555;
            line-height: 1.8;
            margin-bottom: 20px;
        }
        
        .mission-vision {
            display: flex;
            gap: 30px;
            margin: 40px 0;
        }
        
        .mission, .vision {
            flex: 1;
            background-color: #f9f9ff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .mission h3, .vision h3 {
            color: var(--primary);
            margin-bottom: 15px;
            font-size: 22px;
            display: flex;
            align-items: center;
        }
        
        .mission h3 i, .vision h3 i {
            margin-right: 10px;
            color: var(--accent);
        }
        
        /* Team Section */
        .team {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 30px;
            margin-top: 40px;
        }
        
        .team-member {
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s;
        }
        
        .team-member:hover {
            transform: translateY(-5px);
        }
        
        .member-image {
            height: 250px;
            overflow: hidden;
        }
        
        .member-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .team-member:hover .member-image img {
            transform: scale(1.05);
        }
        
        .member-info {
            padding: 20px;
            text-align: center;
        }
        
        .member-info h4 {
            font-size: 18px;
            color: var(--dark);
            margin-bottom: 5px;
        }
        
        .member-info p {
            color: var(--primary);
            font-size: 14px;
            margin-bottom: 15px;
        }
        
        .member-social {
            display: flex;
            justify-content: center;
            gap: 15px;
        }
        
        .member-social a {
            color: var(--dark);
            transition: color 0.3s;
        }
        
        .member-social a:hover {
            color: var(--primary);
        }
        
        /* Stats Section */
        .stats {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin: 40px 0;
        }
        
        .stat-item {
            flex: 1;
            min-width: 200px;
            background-color: var(--primary);
            color: white;
            padding: 30px;
            border-radius: 8px;
            text-align: center;
        }
        
        .stat-item h3 {
            font-size: 42px;
            margin-bottom: 5px;
        }
        
        .stat-item p {
            color: white;
            opacity: 0.9;
            font-size: 16px;
        }
        
        /* Features */
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
            margin: 40px 0;
        }
        
        .feature-item {
            background-color: #f9f9ff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s;
        }
        
        .feature-item:hover {
            transform: translateY(-5px);
        }
        
        .feature-icon {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background-color: rgba(93, 95, 239, 0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
            color: var(--primary);
            font-size: 24px;
        }
        
        .feature-item h4 {
            font-size: 20px;
            color: var(--dark);
            margin-bottom: 15px;
        }
        
        /* Footer */
        footer {
            background-color: var(--dark);
            color: white;
            padding: 60px 5%;
            text-align: center;
        }
        
        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .footer-logo {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 30px;
        }
        
        .footer-logo img {
            height: 50px;
            margin-right: 10px;
        }
        
        .footer-logo h2 {
            color: white;
            font-size: 24px;
            font-weight: 700;
        }
        
        .footer-logo span {
            color: var(--secondary);
        }
        
        .footer-links {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-bottom: 30px;
        }
        
        .footer-links a {
            color: white;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-links a:hover {
            color: var(--secondary);
        }
        
        .social-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .social-links a {
            color: white;
            font-size: 20px;
            transition: color 0.3s;
        }
        
        .social-links a:hover {
            color: var(--secondary);
        }
        
        .copyright {
            opacity: 0.7;
            font-size: 14px;
        }
        
        /* Responsive Styles */
        @media (max-width: 1024px) {
            .mission-vision {
                flex-direction: column;
            }
            
            .hero h1 {
                font-size: 42px;
            }
        }
        
        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                padding: 15px 5%;
            }
            
            .logo {
                margin-bottom: 15px;
            }
            
            .nav-links {
                gap: 15px;
            }
            
            .hero h1 {
                font-size: 36px;
            }
            
            .hero p {
                font-size: 16px;
            }
            
            .section h2 {
                font-size: 28px;
            }
            
            .stat-item {
                min-width: 150px;
            }
        }
        
        @media (max-width: 576px) {
            .hero {
                padding: 80px 5%;
            }
            
            .hero h1 {
                font-size: 32px;
            }
            
            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .stats {
                flex-direction: column;
            }
            
            .mission, .vision {
                padding: 20px;
            }
            
            .feature-item {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav>
        <div class="navbar">
            <div class="logo">
                <h1>Neuro<span>Care</span></h1>
            </div>
            <div class="nav-links">
                <a href="index.html">Home</a>
                <a href="about.html" class="active">About Us</a>
                <a href="services.html">Services</a>
                <a href="doctors.html">Our Team</a>
                <a href="contact.html">Contact</a>
            </div>
        </div>
    </nav>
    
    <!-- Hero Section -->
    <section class="hero">
        <h1>About NeuroCare Clinic</h1>
        <p>Pioneers in neurological care, providing advanced treatments and compassionate support for patients with complex neurological conditions.</p>
    </section>
    
    <!-- Main Content -->
    <main class="container">
        <section class="section">
            <h2>Our Story</h2>
            <p>Founded in 2008 by Dr. Emily Richardson, NeuroCare began as a small practice with a vision to transform neurological care. What started as a single-office clinic has grown into a regional center of excellence, serving thousands of patients each year.</p>
            <p>Today, we're recognized as leaders in the treatment of Parkinson's disease, Alzheimer's, epilepsy, multiple sclerosis, and other complex neurological conditions. Our growth has been guided by an unwavering commitment to patient-centered care and scientific innovation.</p>
        </section>
        
        <div class="mission-vision">
            <div class="mission">
                <h3><i class="fas fa-bullseye"></i> Our Mission</h3>
                <p>To provide exceptional, evidence-based neurological care that improves quality of life for our patients through innovative treatments, compassionate support, and continuous advancement of neurological medicine.</p>
            </div>
            <div class="vision">
                <h3><i class="fas fa-eye"></i> Our Vision</h3>
                <p>To be the nation's leading neurological care center, recognized for clinical excellence, groundbreaking research, and transformative patient outcomes in the field of neuroscience.</p>
            </div>
        </div>
        
        <section class="section">
            <h2>Why Choose NeuroCare?</h2>
            <p>At NeuroCare, we combine cutting-edge technology with personalized care to deliver the best possible outcomes for our patients.</p>
            
            <div class="features">
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-brain"></i>
                    </div>
                    <h4>Specialized Expertise</h4>
                    <p>Our neurologists are fellowship-trained in specific neurological subspecialties, ensuring you receive the most advanced care for your condition.</p>
                </div>
                
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-flask"></i>
                    </div>
                    <h4>Research-Driven Care</h4>
                    <p>As a teaching hospital affiliate, we offer access to cutting-edge clinical trials and innovative treatments not available elsewhere.</p>
                </div>
                
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-heartbeat"></i>
                    </div>
                    <h4>Comprehensive Approach</h4>
                    <p>We treat the whole person, not just the neurological condition, with integrated support services and rehabilitation programs.</p>
                </div>
            </div>
        </section>
        
        <section class="section">
            <h2>Our Specialties</h2>
            <p>NeuroCare provides expert care across the full spectrum of neurological disorders with outstanding outcomes:</p>
            
            <div class="stats">
                <div class="stat-item">
                    <h3>200+</h3>
                    <p>Parkinson's Patients Treated Annually</p>
                </div>
                <div class="stat-item" style="background-color: var(--accent);">
                    <h3>95%</h3>
                    <p>Patient Satisfaction Rate</p>
                </div>
                <div class="stat-item" style="background-color: var(--dark);">
                    <h3>15+</h3>
                    <p>Clinical Trials Active</p>
                </div>
            </div>
        </section>
        
        <section class="section">
            <h2>Our Team</h2>
            <p>NeuroCare's strength lies in our team of dedicated professionals who bring world-class expertise and genuine compassion to every patient interaction.</p>
            
            <div class="team">
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1740&q=80" alt="Dr. Emily Richardson">
                    </div>
                    <div class="member-info">
                        <h4>Dr. Emily Richardson</h4>
                        <p>Founder & Chief Neurologist</p>
                        <div class="member-social">
                            <a href="#"><i class="fab fa-linkedin"></i></a>
                            <a href="#"><i class="fas fa-envelope"></i></a>
                        </div>
                    </div>
                </div>
                
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://images.unsplash.com/photo-1622253692010-333f2da6031d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1528&q=80" alt="Dr. Michael Chen">
                    </div>
                    <div class="member-info">
                        <h4>Dr. Michael Chen</h4>
                        <p>Director of Neurosurgery</p>
                        <div class="member-social">
                            <a href="#"><i class="fab fa-linkedin"></i></a>
                            <a href="#"><i class="fas fa-envelope"></i></a>
                        </div>
                    </div>
                </div>
                
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://images.unsplash.com/photo-1594824476967-48c8b964273f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=774&q=80" alt="Dr. Sarah Johnson">
                    </div>
                    <div class="member-info">
                        <h4>Dr. Sarah Johnson</h4>
                        <p>Head of Research</p>
                        <div class="member-social">
                            <a href="#"><i class="fab fa-linkedin"></i></a>
                            <a href="#"><i class="fas fa-envelope"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        
        <section class="section">
            <h2>Our Facilities</h2>
            <p>Our state-of-the-art facility is designed specifically for neurological care, featuring:</p>
            <ul style="margin-left: 20px; margin-bottom: 20px; color: #555;">
                <li style="margin-bottom: 10px;">Advanced neuroimaging center with 3T MRI and CT scanners</li>
                <li style="margin-bottom: 10px;">Dedicated neurophysiology lab for EEG and EMG studies</li>
                <li style="margin-bottom: 10px;">Modern neurosurgical suites with intraoperative MRI</li>
                <li style="margin-bottom: 10px;">Comfortable patient recovery areas designed for neurological patients</li>
                <li style="margin-bottom: 10px;">On-site rehabilitation gym with specialized neuro equipment</li>
            </ul>
        </section>
    </main>
    
    <!-- Footer -->
    <footer>
        <div class="footer-content">
            <div class="footer-logo">
                <h2>Neuro<span>Care</span></h2>
            </div>
            
            <div class="footer-links">
                <a href="index.html">Home</a>
                <a href="about.html">About</a>
                <a href="services.html">Services</a>
                <a href="doctors.html">Our Team</a>
                <a href="contact.html">Contact</a>
                <a href="privacy.html">Privacy Policy</a>
            </div>
            
            <div class="social-links">
                <a href="#"><i class="fab fa-facebook-f"></i></a>
                <a href="#"><i class="fab fa-twitter"></i></a>
                <a href="#"><i class="fab fa-linkedin-in"></i></a>
                <a href="#"><i class="fab fa-instagram"></i></a>
            </div>
            
            <p class="copyright">© 2023 NeuroCare Clinic. All Rights Reserved.</p>
        </div>
    </footer>
</body>
</html>
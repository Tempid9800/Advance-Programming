<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Our Neurology Specialists | NeuroCare Clinic</title>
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
        .team-hero {
            background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), 
                        url('https://images.unsplash.com/photo-1576091160550-2173dba999ef?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1740&q=80') no-repeat center center/cover;
            color: white;
            padding: 100px 5%;
            text-align: center;
        }
        
        .team-hero h1 {
            font-size: 48px;
            margin-bottom: 20px;
            font-weight: 700;
        }
        
        .team-hero p {
            font-size: 18px;
            max-width: 700px;
            margin: 0 auto 30px;
            opacity: 0.9;
        }
        
        /* Main Content */
        .team-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 80px 5%;
            background-color: white;
        }
        
        .section-header {
            text-align: center;
            margin-bottom: 60px;
        }
        
        .section-header h2 {
            font-size: 36px;
            color: var(--primary);
            margin-bottom: 15px;
        }
        
        .section-header p {
            color: #666;
            max-width: 700px;
            margin: 0 auto;
        }
        
        /* Team Filter */
        .team-filter {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 40px;
        }
        
        .filter-btn {
            padding: 8px 20px;
            background-color: #f9f9ff;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            font-weight: 500;
            transition: all 0.3s;
        }
        
        .filter-btn:hover, .filter-btn.active {
            background-color: var(--primary);
            color: white;
        }
        
        /* Team Grid */
        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 30px;
        }
        
        .team-card {
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s;
        }
        
        .team-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }
        
        .card-image {
            height: 300px;
            overflow: hidden;
            position: relative;
        }
        
        .card-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .team-card:hover .card-image img {
            transform: scale(1.05);
        }
        
        .card-specialty {
            position: absolute;
            bottom: 0;
            left: 0;
            background-color: var(--primary);
            color: white;
            padding: 5px 15px;
            font-size: 14px;
        }
        
        .card-content {
            padding: 25px;
        }
        
        .card-content h3 {
            font-size: 22px;
            color: var(--dark);
            margin-bottom: 5px;
        }
        
        .card-content p.qualification {
            color: var(--primary);
            font-size: 14px;
            margin-bottom: 15px;
        }
        
        .card-content p.bio {
            color: #666;
            font-size: 14px;
            margin-bottom: 20px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        
        .card-details {
            border-top: 1px solid #eee;
            padding-top: 15px;
            margin-top: 15px;
        }
        
        .detail-item {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
        }
        
        .detail-item i {
            width: 25px;
            color: var(--primary);
        }
        
        .detail-item span {
            font-size: 14px;
            color: #555;
        }
        
        .card-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
        }
        
        .consultation-fee {
            font-weight: 600;
            color: var(--primary);
        }
        
        .view-profile {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
            font-size: 14px;
            transition: color 0.3s;
        }
        
        .view-profile:hover {
            color: var(--primary-dark);
        }
        
        /* Specialties Section */
        .specialties {
            margin-top: 80px;
        }
        
        .specialty-list {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 40px;
        }
        
        .specialty-item {
            background-color: #f9f9ff;
            padding: 25px;
            border-radius: 8px;
            text-align: center;
            transition: transform 0.3s;
        }
        
        .specialty-item:hover {
            transform: translateY(-5px);
        }
        
        .specialty-icon {
            width: 60px;
            height: 60px;
            margin: 0 auto 15px;
            background-color: rgba(93, 95, 239, 0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            font-size: 24px;
        }
        
        .specialty-item h4 {
            font-size: 18px;
            color: var(--dark);
            margin-bottom: 10px;
        }
        
        .specialty-item p {
            font-size: 14px;
            color: #666;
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
        @media (max-width: 992px) {
            .team-hero h1 {
                font-size: 42px;
            }
            
            .section-header h2 {
                font-size: 32px;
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
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .team-hero h1 {
                font-size: 36px;
            }
            
            .team-hero p {
                font-size: 16px;
            }
            
            .card-image {
                height: 250px;
            }
        }
        
        @media (max-width: 576px) {
            .team-hero {
                padding: 80px 5%;
            }
            
            .team-hero h1 {
                font-size: 32px;
            }
            
            .team-container {
                padding: 60px 5%;
            }
            
            .team-grid {
                grid-template-columns: 1fr;
            }
            
            .footer-links {
                flex-direction: column;
                gap: 15px;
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
                <a href="about.html">About Us</a>
                <a href="services.html">Services</a>
                <a href="doctors.html" class="active">Our Team</a>
                <a href="contact.html">Contact</a>
            </div>
        </div>
    </nav>
    
    <!-- Hero Section -->
    <section class="team-hero">
        <h1>Meet Our Neurology Specialists</h1>
        <p>Our team of board-certified neurologists and neurosurgeons brings world-class expertise to your care.</p>
    </section>
    
    <!-- Main Content -->
    <main class="team-container">
        <div class="section-header">
            <h2>Our Expert Team</h2>
            <p>NeuroCare's specialists are leaders in their fields, combining clinical excellence with compassionate patient care.</p>
        </div>
        
        <!-- Team Filter -->
        <div class="team-filter">
            <button class="filter-btn active" data-filter="all">All Specialists</button>
            <button class="filter-btn" data-filter="neurology">Neurology</button>
            <button class="filter-btn" data-filter="neurosurgery">Neurosurgery</button>
            <button class="filter-btn" data-filter="pediatrics">Pediatric Neurology</button>
            <button class="filter-btn" data-filter="movement">Movement Disorders</button>
        </div>
        
        <!-- Team Grid -->
        <div class="team-grid">
            <!-- Doctor 1 -->
            <div class="team-card" data-category="neurology movement">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1740&q=80" alt="Dr. Emily Richardson">
                    <div class="card-specialty">Movement Disorders</div>
                </div>
                <div class="card-content">
                    <h3>Dr. Emily Richardson</h3>
                    <p class="qualification">MD, PhD - Neurology</p>
                    <p class="bio">Specializing in Parkinson's disease and movement disorders with over 15 years of experience in neurological care and research.</p>
                    <div class="card-details">
                        <div class="detail-item">
                            <i class="fas fa-envelope"></i>
                            <span>erichardson@neurocare.com</span>
                        </div>
                        <div class="detail-item">
                            <i class="fas fa-phone-alt"></i>
                            <span>(800) 555-1001</span>
                        </div>
                    </div>
                    <div class="card-footer">
                        <span class="consultation-fee">$250 Consultation</span>
                        <a href="dr-richardson.html" class="view-profile">View Profile →</a>
                    </div>
                </div>
            </div>
            
            <!-- Doctor 2 -->
            <div class="team-card" data-category="neurosurgery">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1622253692010-333f2da6031d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1528&q=80" alt="Dr. Michael Chen">
                    <div class="card-specialty">Neurosurgery</div>
                </div>
                <div class="card-content">
                    <h3>Dr. Michael Chen</h3>
                    <p class="qualification">MD - Neurosurgery</p>
                    <p class="bio">Expert in minimally invasive spine surgery and brain tumor resection with exceptional surgical outcomes.</p>
                    <div class="card-details">
                        <div class="detail-item">
                            <i class="fas fa-envelope"></i>
                            <span>mchen@neurocare.com</span>
                        </div>
                        <div class="detail-item">
                            <i class="fas fa-phone-alt"></i>
                            <span>(800) 555-1002</span>
                        </div>
                    </div>
                    <div class="card-footer">
                        <span class="consultation-fee">$300 Consultation</span>
                        <a href="dr-chen.html" class="view-profile">View Profile →</a>
                    </div>
                </div>
            </div>
            
            <!-- Doctor 3 -->
            <div class="team-card" data-category="neurology pediatrics">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1594824476967-48c8b964273f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=774&q=80" alt="Dr. Sarah Johnson">
                    <div class="card-specialty">Pediatric Neurology</div>
                </div>
                <div class="card-content">
                    <h3>Dr. Sarah Johnson</h3>
                    <p class="qualification">MD - Pediatric Neurology</p>
                    <p class="bio">Specializes in childhood epilepsy, developmental disorders, and neurological conditions in children.</p>
                    <div class="card-details">
                        <div class="detail-item">
                            <i class="fas fa-envelope"></i>
                            <span>sjohnson@neurocare.com</span>
                        </div>
                        <div class="detail-item">
                            <i class="fas fa-phone-alt"></i>
                            <span>(800) 555-1003</span>
                        </div>
                    </div>
                    <div class="card-footer">
                        <span class="consultation-fee">$225 Consultation</span>
                        <a href="dr-johnson.html" class="view-profile">View Profile →</a>
                    </div>
                </div>
            </div>
            
            <!-- Doctor 4 -->
            <div class="team-card" data-category="neurology">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1651008376811-b90baee60c1f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=774&q=80" alt="Dr. David Wilson">
                    <div class="card-specialty">Neurology</div>
                </div>
                <div class="card-content">
                    <h3>Dr. David Wilson</h3>
                    <p class="qualification">MD, PhD - Neurology</p>
                    <p class="bio">Specializes in multiple sclerosis and neuroimmunology with extensive research experience.</p>
                    <div class="card-details">
                        <div class="detail-item">
                            <i class="fas fa-envelope"></i>
                            <span>dwilson@neurocare.com</span>
                        </div>
                        <div class="detail-item">
                            <i class="fas fa-phone-alt"></i>
                            <span>(800) 555-1004</span>
                        </div>
                    </div>
                    <div class="card-footer">
                        <span class="consultation-fee">$250 Consultation</span>
                        <a href="dr-wilson.html" class="view-profile">View Profile →</a>
                    </div>
                </div>
            </div>
            
            <!-- Doctor 5 -->
            <div class="team-card" data-category="neurosurgery">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1622253692010-333f2da6031d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1528&q=80" alt="Dr. Robert Garcia">
                    <div class="card-specialty">Neurosurgery</div>
                </div>
                <div class="card-content">
                    <h3>Dr. Robert Garcia</h3>
                    <p class="qualification">MD - Neurosurgery</p>
                    <p class="bio">Expert in cerebrovascular surgery and treatment of complex brain aneurysms.</p>
                    <div class="card-details">
                        <div class="detail-item">
                            <i class="fas fa-envelope"></i>
                            <span>rgarcia@neurocare.com</span>
                        </div>
                        <div class="detail-item">
                            <i class="fas fa-phone-alt"></i>
                            <span>(800) 555-1005</span>
                        </div>
                    </div>
                    <div class="card-footer">
                        <span class="consultation-fee">$350 Consultation</span>
                        <a href="dr-garcia.html" class="view-profile">View Profile →</a>
                    </div>
                </div>
            </div>
            
            <!-- Doctor 6 -->
            <div class="team-card" data-category="neurology movement">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1740&q=80" alt="Dr. Jennifer Lee">
                    <div class="card-specialty">Movement Disorders</div>
                </div>
                <div class="card-content">
                    <h3>Dr. Jennifer Lee</h3>
                    <p class="qualification">MD - Neurology</p>
                    <p class="bio">Specializes in dystonia, tremor disorders, and deep brain stimulation therapy.</p>
                    <div class="card-details">
                        <div class="detail-item">
                            <i class="fas fa-envelope"></i>
                            <span>jlee@neurocare.com</span>
                        </div>
                        <div class="detail-item">
                            <i class="fas fa-phone-alt"></i>
                            <span>(800) 555-1006</span>
                        </div>
                    </div>
                    <div class="card-footer">
                        <span class="consultation-fee">$275 Consultation</span>
                        <a href="dr-lee.html" class="view-profile">View Profile →</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Specialties Section -->
        <div class="specialties">
            <div class="section-header">
                <h2>Our Specialties</h2>
                <p>NeuroCare provides comprehensive treatment for a wide range of neurological conditions</p>
            </div>
            
            <div class="specialty-list">
                <div class="specialty-item">
                    <div class="specialty-icon">
                        <i class="fas fa-brain"></i>
                    </div>
                    <h4>Movement Disorders</h4>
                    <p>Parkinson's disease, dystonia, essential tremor, and other movement disorders</p>
                </div>
                
                <div class="specialty-item">
                    <div class="specialty-icon">
                        <i class="fas fa-head-side-virus"></i>
                    </div>
                    <h4>Epilepsy</h4>
                    <p>Diagnosis and treatment of seizure disorders in adults and children</p>
                </div>
                
                <div class="specialty-item">
                    <div class="specialty-icon">
                        <i class="fas fa-memory"></i>
                    </div>
                    <h4>Memory Disorders</h4>
                    <p>Alzheimer's disease, dementia, and cognitive impairment evaluation</p>
                </div>
                
                <div class="specialty-item">
                    <div class="specialty-icon">
                        <i class="fas fa-bone"></i>
                    </div>
                    <h4>Spine Disorders</h4>
                    <p>Minimally invasive treatments for spine conditions and injuries</p>
                </div>
            </div>
        </div>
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

    <script>
        // Team Filter Functionality
        const filterButtons = document.querySelectorAll('.filter-btn');
        const teamCards = document.querySelectorAll('.team-card');
        
        filterButtons.forEach(button => {
            button.addEventListener('click', () => {
                // Update active button
                filterButtons.forEach(btn => btn.classList.remove('active'));
                button.classList.add('active');
                
                const filterValue = button.getAttribute('data-filter');
                
                // Filter team cards
                teamCards.forEach(card => {
                    if (filterValue === 'all' || card.getAttribute('data-category').includes(filterValue)) {
                        card.style.display = 'block';
                    } else {
                        card.style.display = 'none';
                    }
                });
            });
        });
    </script>
</body>
</html>
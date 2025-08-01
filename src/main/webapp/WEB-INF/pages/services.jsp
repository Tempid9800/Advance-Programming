<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Our Neurology Services | NeuroCare Clinic</title>
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
    />
    <link
      href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
      rel="stylesheet"
    />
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
        font-family: "Poppins", sans-serif;
        background-color: #f5f5f5;
        color: #333;
        line-height: 1.6;
      }

      /* Navigation */
      nav {
        background-color: white;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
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
      .services-hero {
        background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)),
          url("https://images.unsplash.com/photo-1579684453423-f84349ef60b0?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1742&q=80")
            no-repeat center center/cover;
        color: white;
        padding: 100px 5%;
        text-align: center;
      }

      .services-hero h1 {
        font-size: 48px;
        margin-bottom: 20px;
        font-weight: 700;
      }

      .services-hero p {
        font-size: 18px;
        max-width: 700px;
        margin: 0 auto 30px;
        opacity: 0.9;
      }

      /* Main Content */
      .services-container {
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

      /* Services Grid */
      .services-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
        gap: 30px;
        margin-bottom: 60px;
      }

      .service-card {
        background-color: white;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        transition: all 0.3s;
      }

      .service-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
      }

      .service-image {
        height: 200px;
        overflow: hidden;
      }

      .service-image img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s;
      }

      .service-card:hover .service-image img {
        transform: scale(1.05);
      }

      .service-content {
        padding: 30px;
      }

      .service-content h3 {
        font-size: 22px;
        color: var(--dark);
        margin-bottom: 15px;
      }

      .service-content p {
        color: #666;
        margin-bottom: 20px;
      }

      .service-features {
        margin-bottom: 25px;
      }

      .feature-item {
        display: flex;
        align-items: flex-start;
        margin-bottom: 10px;
      }

      .feature-item i {
        color: var(--primary);
        margin-right: 10px;
        margin-top: 3px;
      }

      .service-footer {
        display: flex;
        justify-content: space-between;
        align-items: center;
      }

      .learn-more {
        color: var(--primary);
        text-decoration: none;
        font-weight: 500;
        transition: color 0.3s;
      }

      .learn-more:hover {
        color: var(--primary-dark);
      }

      /* Diagnostic Services */
      .diagnostics {
        margin-top: 80px;
      }

      .diagnostics-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 30px;
        margin-top: 40px;
      }

      .diagnostic-card {
        background-color: #f9f9ff;
        padding: 30px;
        border-radius: 8px;
        text-align: center;
        transition: transform 0.3s;
      }

      .diagnostic-card:hover {
        transform: translateY(-5px);
      }

      .diagnostic-icon {
        width: 70px;
        height: 70px;
        margin: 0 auto 20px;
        background-color: rgba(93, 95, 239, 0.1);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: var(--primary);
        font-size: 28px;
      }

      .diagnostic-card h4 {
        font-size: 18px;
        color: var(--dark);
        margin-bottom: 15px;
      }

      .diagnostic-card p {
        color: #666;
        font-size: 14px;
      }

      /* CTA Section */
      .cta-section {
        background: linear-gradient(
          135deg,
          var(--primary),
          var(--primary-dark)
        );
        color: white;
        padding: 80px 5%;
        text-align: center;
        margin-top: 80px;
        border-radius: 8px;
      }

      .cta-section h2 {
        font-size: 32px;
        margin-bottom: 20px;
      }

      .cta-section p {
        max-width: 700px;
        margin: 0 auto 30px;
        opacity: 0.9;
      }

      .cta-btn {
        display: inline-block;
        padding: 15px 35px;
        background-color: white;
        color: var(--primary);
        border-radius: 50px;
        text-decoration: none;
        font-weight: 600;
        transition: all 0.3s;
      }

      .cta-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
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
        .services-hero h1 {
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

        .services-hero h1 {
          font-size: 36px;
        }

        .services-hero p {
          font-size: 16px;
        }

        .services-grid {
          grid-template-columns: 1fr;
        }
      }

      @media (max-width: 576px) {
        .services-hero {
          padding: 80px 5%;
        }

        .services-hero h1 {
          font-size: 32px;
        }

        .services-container {
          padding: 60px 5%;
        }

        .cta-section {
          padding: 60px 5%;
        }

        .cta-section h2 {
          font-size: 28px;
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
          <a href="/">Home</a>
          <a href="/about">About Us</a>
          <a href="/services" class="active">Services</a>
          <a href="/doctors">Our Team</a>
          <a href="/contact">Contact</a>
        </div>
      </div>
    </nav>

    <!-- Hero Section -->
    <section class="services-hero">
      <h1>Comprehensive Neurological Services</h1>
      <p>
        Advanced diagnostics, treatments, and therapies for all neurological
        conditions
      </p>
    </section>

    <!-- Main Content -->
    <main class="services-container">
      <div class="section-header">
        <h2>Our Neurology Services</h2>
        <p>
          NeuroCare offers a full spectrum of neurological care, from diagnosis
          to treatment and rehabilitation.
        </p>
      </div>

      <!-- Services Grid -->
      <div class="services-grid">
        <!-- Service 1 -->
        <div class="service-card">
          <div class="service-image">
            <img
              src="https://dovehomecare.com/wp-content/themes/yootheme/cache/b0/Parkinsons-Disease-main-b05d7fb8.jpeg"
              alt="Movement Disorders"
            />
          </div>
          <div class="service-content">
            <h3>Movement Disorders Treatment</h3>
            <p>
              Comprehensive care for Parkinson's disease, essential tremor,
              dystonia, and other movement disorders.
            </p>

            <div class="service-features">
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Deep Brain Stimulation (DBS) therapy</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Botulinum toxin injections</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Advanced medication management</span>
              </div>
            </div>

            <div class="service-footer">
              <a href="movement-disorders.html" class="learn-more"
                >Learn More →</a
              >
            </div>
          </div>
        </div>

        <!-- Service 2 -->
        <div class="service-card">
          <div class="service-image">
            <img
              src="https://images.unsplash.com/photo-1576091160550-2173dba999ef?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1740&q=80"
              alt="Epilepsy Care"
            />
          </div>
          <div class="service-content">
            <h3>Epilepsy & Seizure Disorders</h3>
            <p>
              Specialized evaluation and treatment for epilepsy and complex
              seizure disorders.
            </p>

            <div class="service-features">
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Video EEG monitoring</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Medication management</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Surgical evaluation</span>
              </div>
            </div>

            <div class="service-footer">
              <a href="epilepsy-care.html" class="learn-more">Learn More →</a>
            </div>
          </div>
        </div>

        <!-- Service 3 -->
        <div class="service-card">
          <div class="service-image">
            <img
              src="https://images.unsplash.com/photo-1579684453423-f84349ef60b0?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1742&q=80"
              alt="Memory Disorders"
            />
          </div>
          <div class="service-content">
            <h3>Memory & Cognitive Disorders</h3>
            <p>
              Evaluation and management of Alzheimer's disease, dementia, and
              cognitive impairment.
            </p>

            <div class="service-features">
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Comprehensive neurocognitive testing</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Medication management</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Caregiver support programs</span>
              </div>
            </div>

            <div class="service-footer">
              <a href="memory-disorders.html" class="learn-more"
                >Learn More →</a
              >
            </div>
          </div>
        </div>

        <!-- Service 4 -->
        <div class="service-card">
          <div class="service-image">
            <img
              src="https://i-cf65.ch-static.com/content/dam/cf-consumer-healthcare/health-professionals/en_US/pain-relief/image016_970x416.jpg?auto=format"
              alt="Headache Treatment"
            />
          </div>
          <div class="service-content">
            <h3>Headache & Migraine Center</h3>
            <p>
              Specialized care for chronic headaches, migraines, and facial pain
              syndromes.
            </p>

            <div class="service-features">
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Botox therapy for chronic migraines</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Nerve block procedures</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Personalized treatment plans</span>
              </div>
            </div>

            <div class="service-footer">
              <a href="headache-center.html" class="learn-more">Learn More →</a>
            </div>
          </div>
        </div>

        <!-- Service 5 -->
        <div class="service-card">
          <div class="service-image">
            <img
              src="https://s.marketwatch.com/public/resources/images/MW-ES260_multip_ZR_20160722150031.jpg"
              alt="Multiple Sclerosis"
            />
          </div>
          <div class="service-content">
            <h3>Multiple Sclerosis Center</h3>
            <p>
              Comprehensive care for MS and other neuroimmunological disorders.
            </p>

            <div class="service-features">
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Advanced disease-modifying therapies</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Infusion center services</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Rehabilitation programs</span>
              </div>
            </div>

            <div class="service-footer">
              <a href="ms-center.html" class="learn-more">Learn More →</a>
            </div>
          </div>
        </div>

        <!-- Service 6 -->
        <div class="service-card">
          <div class="service-image">
            <img
              src="https://images.unsplash.com/photo-1631815588090-d4bfec5b1ccb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80"
              alt="Pediatric Neurology"
            />
          </div>
          <div class="service-content">
            <h3>Pediatric Neurology</h3>
            <p>
              Specialized neurological care for infants, children, and
              adolescents.
            </p>

            <div class="service-features">
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Developmental disorders evaluation</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Pediatric epilepsy management</span>
              </div>
              <div class="feature-item">
                <i class="fas fa-check-circle"></i>
                <span>Child-friendly environment</span>
              </div>
            </div>

            <div class="service-footer">
              <a href="pediatric-neurology.html" class="learn-more"
                >Learn More →</a
              >
            </div>
          </div>
        </div>
      </div>

      <!-- Diagnostic Services -->
      <div class="diagnostics">
        <div class="section-header">
          <h2>Advanced Diagnostic Services</h2>
          <p>
            State-of-the-art neurological testing and imaging for accurate
            diagnosis
          </p>
        </div>

        <div class="diagnostics-grid">
          <div class="diagnostic-card">
            <div class="diagnostic-icon">
              <i class="fas fa-brain"></i>
            </div>
            <h4>3T MRI</h4>
            <p>High-resolution imaging for brain and spinal cord disorders</p>
          </div>

          <div class="diagnostic-card">
            <div class="diagnostic-icon">
              <i class="fas fa-wave-square"></i>
            </div>
            <h4>EEG</h4>
            <p>Electroencephalogram for seizure disorders and brain function</p>
          </div>

          <div class="diagnostic-card">
            <div class="diagnostic-icon">
              <i class="fas fa-running"></i>
            </div>
            <h4>EMG/NCS</h4>
            <p>Electromyography and nerve conduction studies</p>
          </div>

          <div class="diagnostic-card">
            <div class="diagnostic-icon">
              <i class="fas fa-eye"></i>
            </div>
            <h4>Evoked Potentials</h4>
            <p>Visual, auditory, and sensory evoked potential testing</p>
          </div>
        </div>
      </div>

      <!-- CTA Section -->
      <div class="cta-section">
        <h2>Ready to Take the Next Step?</h2>
        <p>
          Schedule a consultation with one of our neurology specialists to
          discuss your symptoms and treatment options.
        </p>
        <a href="contact.html" class="cta-btn">Request an Appointment</a>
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
  </body>
</html>

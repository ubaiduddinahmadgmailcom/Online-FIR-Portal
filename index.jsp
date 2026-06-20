<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Online FIR Portal</title>
        <style>
            :root {
                --primary: #0072ff;
                --accent: #ff4b2b;
                --bg: #050b16;
                --card-bg: rgba(255, 255, 255, 0.03);
                --border-color: rgba(255, 255, 255, 0.08);
            }

            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }

            html {
                scroll-behavior: smooth;
            }

            body {
                margin: 0;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: var(--bg);
                color: #f5f5f5;
            }

            a {
                text-decoration: none;
                color: inherit;
            }

            /* Header / Navigation */
            .main-header {
                position: fixed;
                top: 0;
                left: 0;
                right: 0;
                height: 70px;
                padding: 0 60px;
                display: flex;
                align-items: center;
                justify-content: space-between;
                background: rgba(3, 8, 20, 0.9);
                backdrop-filter: blur(18px);
                border-bottom: 1px solid var(--border-color);
                z-index: 1000;
            }

            .brand {
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .brand-mark {
                width: 34px;
                height: 34px;
                border-radius: 10px;
                display: flex;
                align-items: center;
                justify-content: center;
                background: linear-gradient(135deg, var(--primary), #00c6ff);
                font-weight: 700;
                font-size: 18px;
                letter-spacing: 1px;
            }

            .brand-text {
                font-weight: 600;
                letter-spacing: 0.06em;
                font-size: 18px;
            }

            .nav {
                display: flex;
                gap: 24px;
                font-size: 14px;
                text-transform: uppercase;
            }

            .nav a {
                position: relative;
                padding-bottom: 4px;
            }

            .nav a::after {
                content: "";
                position: absolute;
                left: 0;
                bottom: 0;
                height: 2px;
                width: 0;
                background: linear-gradient(90deg, var(--primary), var(--accent));
                transition: width 0.3s;
            }

            .nav a:hover::after {
                width: 100%;
            }

            .auth-links {
                display: flex;
                gap: 12px;
            }

            .btn {
                border-radius: 999px;
                padding: 8px 18px;
                font-size: 14px;
                font-weight: 600;
                border: none;
                cursor: pointer;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                transition: all 0.3s ease;
                box-shadow: 0 4px 14px rgba(0, 0, 0, 0.35);
                text-decoration: none;
            }

            .btn-solid {
                background: linear-gradient(135deg, var(--accent), #ff416c);
                color: #fff;
            }

            .btn-solid:hover {
                transform: translateY(-2px) scale(1.02);
                box-shadow: 0 8px 20px rgba(255, 75, 43, 0.55);
            }

            .btn-outline {
                background: transparent;
                color: #fff;
                border: 1px solid rgba(255, 255, 255, 0.6);
            }

            .btn-outline:hover {
                background: rgba(255, 255, 255, 0.08);
                transform: translateY(-2px);
            }

            /* Layout / Sections */
            main {
                margin-top: 70px; /* space under fixed header */
                scroll-snap-type: y proximity;
            }

            .section {
                padding: 90px 9% 110px;
                position: relative;
                scroll-snap-align: start;
            }

            /* Hero Section */
            .hero-section {
                min-height: calc(100vh - 70px);
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 40px;
                overflow: hidden;
            }

            .hero-section::before {
                content: "";
                position: absolute;
                inset: 0;
                background:
                    linear-gradient(120deg, rgba(0, 0, 0, 0.85), rgba(3, 37, 76, 0.85)),
                    url('images/Police.avif') center center/cover no-repeat;
                z-index: -1;
            }

            .hero-content {
                max-width: 520px;
            }

            .hero-eyebrow {
                font-size: 13px;
                text-transform: uppercase;
                letter-spacing: 0.2em;
                color: #9ecfff;
                margin-bottom: 10px;
            }

            .hero-title {
                font-size: 42px;
                line-height: 1.2;
                margin-bottom: 14px;
            }

            .hero-subtitle {
                font-size: 17px;
                color: #d7dde7;
                margin-bottom: 28px;
            }

            .hero-cta {
                display: flex;
                flex-wrap: wrap;
                gap: 16px;
                margin-bottom: 30px;
            }

            .hero-metrics {
                display: flex;
                flex-wrap: wrap;
                gap: 28px;
                font-size: 13px;
                color: #d0d6e4;
            }

            .metric strong {
                display: block;
                font-size: 22px;
                color: #fff;
            }

            .hero-cards {
                width: 360px;
                max-width: 100%;
            }

            .cards-grid {
                display: grid;
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 16px;
            }

            .mini-card {
                background: rgba(10, 20, 40, 0.85);
                border-radius: 18px;
                padding: 14px 14px 12px;
                border: 1px solid rgba(255, 255, 255, 0.12);
                box-shadow: 0 10px 28px rgba(0, 0, 0, 0.45);
            }

            .mini-card img {
                width: 100%;
                border-radius: 12px;
                margin-bottom: 10px;
                height: 110px;
                object-fit: cover;
            }

            .mini-card h3 {
                font-size: 15px;
                margin-bottom: 4px;
            }

            .mini-card p {
                font-size: 12px;
                color: #d0d6e4;
            }

            /* About Section */
            .about-section {
                background: radial-gradient(circle at top left, #11203a, #050b16);
            }

            .about-layout {
                display: grid;
                grid-template-columns: minmax(0, 1.1fr) minmax(0, 1fr);
                gap: 48px;
                align-items: center;
            }

            .about-badge {
                font-size: 13px;
                letter-spacing: 0.18em;
                text-transform: uppercase;
                color: #a6ffcb;
                margin-bottom: 14px;
            }

            .about-title {
                font-size: 30px;
                margin-bottom: 12px;
            }

            .about-text {
                font-size: 15px;
                color: #d2dae6;
                line-height: 1.7;
                margin-bottom: 14px;
            }

            .about-list {
                list-style: none;
                margin-top: 10px;
            }

            .about-list li {
                margin-bottom: 6px;
                font-size: 14px;
            }

            .about-list li::before {
                content: "•";
                color: var(--primary);
                margin-right: 8px;
            }

            .about-image-wrapper {
                position: relative;
            }

            .about-image-main {
                width: 100%;
                border-radius: 20px;
                border: 1px solid rgba(255, 255, 255, 0.16);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6);
                object-fit: cover;
                max-height: 340px;
            }

            .about-stats {
                position: absolute;
                left: 8%;
                bottom: -18px;
                background: rgba(5, 11, 22, 0.95);
                padding: 10px 16px;
                border-radius: 14px;
                border: 1px solid rgba(255, 255, 255, 0.12);
                font-size: 12px;
                box-shadow: 0 12px 32px rgba(0, 0, 0, 0.7);
            }

            .about-stats strong {
                display: block;
                margin-bottom: 3px;
            }

            /* Generic section heading */
            .section-heading {
                text-align: center;
                max-width: 620px;
                margin: 0 auto 40px;
            }

            .section-heading h2 {
                font-size: 30px;
                margin-bottom: 10px;
            }

            .section-heading p {
                font-size: 15px;
                color: #c7cfe0;
            }

            /* Features Section */
            .features-section {
                background: #040814;
            }

            .features-grid {
                display: grid;
                grid-template-columns: repeat(3, minmax(0, 1fr));
                gap: 22px;
            }

            .feature-card {
                background: var(--card-bg);
                border-radius: 18px;
                border: 1px solid var(--border-color);
                padding: 20px 18px 22px;
                box-shadow: 0 10px 26px rgba(0, 0, 0, 0.5);
            }

            .feature-icon {
                width: 40px;
                height: 40px;
                border-radius: 14px;
                background: linear-gradient(135deg, var(--primary), #00c6ff);
                margin-bottom: 12px;
            }

            .feature-card h3 {
                font-size: 17px;
                margin-bottom: 8px;
            }

            .feature-card p {
                font-size: 13px;
                color: #d0d6e4;
            }

            /* Process Section */
            .process-section {
                background: radial-gradient(circle at top, #07162b, #050b16);
            }

            .process-timeline {
                display: grid;
                grid-template-columns: repeat(4, minmax(0, 1fr));
                gap: 18px;
                margin-top: 30px;
            }

            .step {
                background: rgba(8, 16, 34, 0.9);
                border-radius: 18px;
                padding: 16px 14px 18px;
                border: 1px solid rgba(255, 255, 255, 0.12);
            }

            .step-number {
                width: 26px;
                height: 26px;
                border-radius: 999px;
                background: rgba(0, 114, 255, 0.16);
                border: 1px solid rgba(0, 198, 255, 0.8);
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 13px;
                margin-bottom: 8px;
            }

            .step-title {
                font-size: 15px;
                margin-bottom: 6px;
            }

            .step-text {
                font-size: 13px;
                color: #d0d6e4;
            }

            /* Team Section */
            .team-section {
                background: #030711;
            }

            .team-grid {
                display: grid;
                grid-template-columns: repeat(3, minmax(0, 1fr));
                gap: 22px;
            }

            .team-card {
                background: var(--card-bg);
                border-radius: 18px;
                border: 1px solid var(--border-color);
                padding: 18px 16px 20px;
                text-align: center;
            }

            .team-photo {
                width: 86px;
                height: 86px;
                border-radius: 50%;
                object-fit: cover;
                border: 2px solid rgba(0, 198, 255, 0.7);
                margin-bottom: 10px;
            }

            .team-name {
                font-size: 16px;
                margin-bottom: 4px;
            }

            .team-role {
                font-size: 13px;
                color: #9fb1d0;
                margin-bottom: 10px;
            }

            .team-bio {
                font-size: 13px;
                color: #d0d6e4;
            }

            /* Contact Section */
            .contact-section {
                background: radial-gradient(circle at bottom, #0d203a, #050b16);
            }

            .contact-layout {
                display: grid;
                grid-template-columns: minmax(0, 1.2fr) minmax(0, 1fr);
                gap: 40px;
                align-items: flex-start;
            }

            .contact-card {
                background: rgba(7, 15, 32, 0.95);
                border-radius: 20px;
                border: 1px solid var(--border-color);
                padding: 20px 20px 22px;
                box-shadow: 0 16px 38px rgba(0, 0, 0, 0.7);
            }

            .contact-card h3 {
                font-size: 18px;
                margin-bottom: 10px;
            }

            .contact-row {
                margin-top: 10px;
                font-size: 14px;
                color: #d5ddef;
            }

            .contact-row span {
                display: block;
                margin-bottom: 4px;
            }

            .contact-meta {
                font-size: 13px;
                color: #9fafc9;
                margin-top: 14px;
            }

            .contact-list {
                list-style: none;
                margin-top: 10px;
                font-size: 14px;
            }

            .contact-list li {
                margin-bottom: 6px;
            }

            .contact-cta {
                font-size: 14px;
                color: #d0d6e4;
                margin-top: 10px;
            }

            .contact-cta a {
                color: #9ecfff;
                text-decoration: underline;
            }

            /* Footer */
            footer {
                text-align: center;
                padding: 14px 10px 20px;
                font-size: 13px;
                color: #9aa4bf;
                background: #02040a;
                border-top: 1px solid rgba(255, 255, 255, 0.06);
            }

            /* Responsive */
            @media (max-width: 1100px) {
                .about-layout,
                .contact-layout {
                    grid-template-columns: 1fr;
                }

                .hero-section {
                    flex-direction: column;
                    align-items: flex-start;
                }

                .hero-cards {
                    width: 100%;
                }

                .main-header {
                    padding: 0 24px;
                }

                .nav {
                    gap: 16px;
                    font-size: 12px;
                    flex-wrap: wrap;
                    justify-content: center;
                    margin: 0 12px;
                }
            }

            @media (max-width: 900px) {
                .features-grid,
                .process-timeline,
                .team-grid {
                    grid-template-columns: repeat(2, minmax(0, 1fr));
                }
            }

            @media (max-width: 600px) {
                .section {
                    padding: 70px 16px 80px;
                }

                .hero-title {
                    font-size: 32px;
                }

                .features-grid,
                .process-timeline,
                .team-grid {
                    grid-template-columns: 1fr;
                }

                .hero-metrics {
                    gap: 18px;
                }

                .main-header {
                    padding: 0 16px;
                }

                .nav {
                    display: none; /* keep header clean on very small screens */
                }
            }
        </style>
    </head>
    <body>
        <!-- Header -->
        <header class="main-header">
            <div class="brand">
                <div class="brand-mark">FIR</div>
                <div class="brand-text">Online FIR Portal</div>
            </div>

            <nav class="nav">
                <a href="#home">Home</a>
                <a href="#about">About</a>
                <a href="#features">Features</a>
                <a href="#process">How it works</a>
                <a href="#team">Team</a>
                <a href="#contact">Contact</a>
            </nav>

            <div class="auth-links">
                <a href="login.jsp" class="btn btn-outline">Login</a>
                <a href="registration.jsp" class="btn btn-solid">Register</a>
            </div>
        </header>

        <main>
            <!-- Hero / Home -->
            <section id="home" class="section hero-section">
                <div class="hero-content">
                    <div class="hero-eyebrow">Citizen-first policing</div>
                    <h2 class="hero-title">Report crimes online, track FIRs in real time.</h2>
                    <p class="hero-subtitle">
                        The Online FIR Portal enables you to file complaints from anywhere, get
                        acknowledgment instantly, and stay updated at every step of the investigation.
                    </p>

                    <div class="hero-cta">
                        <a href="registration.jsp" class="btn btn-solid">File a New FIR</a>
                        <a href="login.jsp" class="btn btn-outline">Login to Track Case</a>
                    </div>

                    <div class="hero-metrics">
                        <div class="metric">
                            <strong>24x7</strong>
                            Support & FIR filing
                        </div>
                        <div class="metric">
                            <strong>Zero</strong>
                            Paperwork at station
                        </div>
                        <div class="metric">
                            <strong>Secure</strong>
                            Encrypted case records
                        </div>
                    </div>
                </div>

                <div class="hero-cards">
                    <div class="cards-grid">
                        <div class="mini-card">
                            <img src="images/justice.avif" alt="Transparent justice">
                            <h3>Transparent justice</h3>
                            <p>Track the live status of your FIR and investigation updates.</p>
                        </div>
                        <div class="mini-card">
                            <img src="images/Law.avif" alt="Law and order">
                            <h3>Law &amp; order</h3>
                            <p>Help maintain safety by reporting incidents in minutes.</p>
                        </div>
                        <div class="mini-card">
                            <img src="images/Handcraft.webp" alt="Verified officers">
                            <h3>Verified officers</h3>
                            <p>Complaints are routed only to authorized police officials.</p>
                        </div>
                        <div class="mini-card">
                            <img src="images/Police.avif" alt="Digital evidence">
                            <h3>Digital evidence</h3>
                            <p>Attach documents, images, and videos securely with your FIR.</p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- About Section -->
            <section id="about" class="section about-section">
                <div class="about-layout">
                    <div>
                        <div class="about-badge">About the portal</div>
                        <h2 class="about-title">Bringing police services to your fingertips.</h2>
                        <p class="about-text">
                            Online FIR Portal is designed to reduce the time, travel, and anxiety involved in
                            visiting a police station. From filing a complaint to receiving updates, everything
                            happens in one secure place.
                        </p>
                        <p class="about-text">
                            Built for citizens, officers, and administrators, the system ensures that every
                            complaint is documented, acknowledged, and processed with accountability.
                        </p>
                        <ul class="about-list">
                            <li>Register complaints from any device with an internet connection.</li>
                            <li>Automatic FIR number generation &amp; SMS / email alerts.</li>
                            <li>Role-based dashboards for citizens, officers, and admins.</li>
                            <li>Analytics for monitoring crime trends and hotspots.</li>
                        </ul>
                    </div>

                    <div class="about-image-wrapper">
                        <img src="images/Law.avif" alt="Police and law illustration" class="about-image-main">
                        <div class="about-stats">
                            <strong>Citizen-centric, secure &amp; paperless</strong>
                            <div>Designed to support quick response and transparent policing.</div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Features Section -->
            <section id="features" class="section features-section">
                <div class="section-heading">
                    <h2>Key features of Online FIR Portal</h2>
                    <p>
                        Everything you need to file, manage, and monitor crime reports—securely integrated
                        into one responsive web application.
                    </p>
                </div>

                <div class="features-grid">
                    <div class="feature-card">
                        <div class="feature-icon"></div>
                        <h3>Online FIR Registration</h3>
                        <p>
                            Submit complaints with detailed descriptions, locations, and attachments without
                            visiting the police station.
                        </p>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon"></div>
                        <h3>Case Tracking Dashboard</h3>
                        <p>
                            Login to view FIR numbers, assigned officers, case history, and latest action taken.
                        </p>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon"></div>
                        <h3>Secure Document Storage</h3>
                        <p>
                            Upload photos, videos, and documents as evidence. All files are stored with strict
                            access control.
                        </p>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon"></div>
                        <h3>Notifications &amp; Alerts</h3>
                        <p>
                            Receive SMS / email alerts whenever there is a major update in your case.
                        </p>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon"></div>
                        <h3>Role-based Access</h3>
                        <p>
                            Different login panels for citizens, police officers, and administrators with
                            dedicated tools.
                        </p>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon"></div>
                        <h3>Analytics &amp; Reports</h3>
                        <p>
                            Generate reports on crime categories, locations, and response times for better
                            planning.
                        </p>
                    </div>
                </div>
            </section>

            <!-- Process Section -->
            <section id="process" class="section process-section">
                <div class="section-heading">
                    <h2>How the portal works</h2>
                    <p>
                        A simple, transparent, four-step flow that keeps everyone informed—from the moment an
                        FIR is submitted until closure.
                    </p>
                </div>

                <div class="process-timeline">
                    <div class="step">
                        <div class="step-number">1</div>
                        <div class="step-title">Create your account</div>
                        <p class="step-text">
                            Click Register, verify your details, and create a secure login for the portal.
                        </p>
                    </div>
                    <div class="step">
                        <div class="step-number">2</div>
                        <div class="step-title">File FIR online</div>
                        <p class="step-text">
                            Fill in incident details, parties involved, location, and attach any supporting
                            evidence.
                        </p>
                    </div>
                    <div class="step">
                        <div class="step-number">3</div>
                        <div class="step-title">Officer review</div>
                        <p class="step-text">
                            The complaint is assigned to a police officer who verifies, registers, and begins
                            investigation.
                        </p>
                    </div>
                    <div class="step">
                        <div class="step-number">4</div>
                        <div class="step-title">Track &amp; updates</div>
                        <p class="step-text">
                            Login anytime to track case progress, next actions, and final report.
                        </p>
                    </div>
                </div>
            </section>

            <!-- Team Section -->
            <section id="team" class="section team-section">
                <div class="section-heading">
                    <h2>Contact Us - Nagpur City Police </h2>
                    <p>
                        A dedicated group of officers and technical experts ensure that every online FIR is
                        handled quickly and fairly.
                    </p>
                </div>

                <div class="team-grid">
                    <div class="team-card">
                        <img src="images/officer1.jpg.jpeg" alt="Duty Officer" class="team-photo">
                        <div class="team-name">Dr. Ravinder Kumar Singal</div>
                        <div class="team-role">Commissioner of Police </div>
                        <p class="team-bio">
                            Office: 2590601, 2871410, 6000, 6010, 6011
                        </p>
                    </div>
                    <div class="team-card">
                        <img src="images/officer2.jpg.jpeg" alt="Senior Superintendent" class="team-photo">
                        <div class="team-name">Sh.Navinchandra Reddy</div>
                        <div class="team-role">Joint Commissioner of Police</div>
                        <p class="team-bio">
                            Office: 2581321, 2871411,2586602,6001,6004/6051
                        </p>
                    </div>
                    <div class="team-card">
                        <img src="images/officer3.jpg.jpeg" alt="System Administrator" class="team-photo">
                        <div class="team-name">Shri Rahul Maknikar</div>
                        <div class="team-role">DCP Crime (Detection)</div>
                        <p class="team-bio">
                           Office: 2871418, 2566663, 5000, 5010, 5011
                        </p>
                    </div>
                </div>
            </section>

            <!-- Contact Section -->
            <section id="contact" class="section contact-section">
                <div class="contact-layout">
                    <div>
                        <div class="section-heading" style="text-align:left; margin:0 0 18px 0;">
                            <h2>Need help or have a query?</h2>
                            <p>
                                For emergencies always dial your local police helpline first. For
                                portal-related issues and non-emergency complaints, use the details below.
                            </p>
                        </div>
                        <div class="contact-cta">
                            <p>
                                Already registered?
                                <strong><a href="login.jsp">Login now</a></strong>
                                to view your case updates or file a follow‑up complaint.
                            </p>
                        </div>
                    </div>

                    <div class="contact-card">
                        <h3>Contact &amp; Support</h3>
                        <div class="contact-row">
                            <span><strong>Helpline (24x7):</strong> 100 / 112</span>
                            <span><strong>National Cyber Crime Portal:</strong>https://cybercrime.gov.in</span>
                            <span><strong>Maharashtra Police Official Website:</strong> https://www.mahapolice.gov.in</span>
                        </div>
                        <ul class="contact-list">
                            <li>General Support: cp.nagpur@mahapolice.gov.in</li>
                            <li>Cyber Cell Nagpur:cyberps.nagpur@mahapolice.gov.in</li>
                            
                        </ul>
                        
                    </div>
                </div>
            </section>
        </main>

        <!-- Footer -->
        <footer>
            &copy; 2025 Online FIR Portal. All rights reserved.
        </footer>
    </body>
</html>
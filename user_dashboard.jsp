<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>User Dashboard - Online FIR</title>
    <%
    if (session == null || session.getAttribute("role") == null 
        || !session.getAttribute("role").equals("USER")) {

        response.sendRedirect("login.jsp");
        return;
    }

    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires", 0);
%>

    <style>
        :root {
            --sidebar-bg: #0b1b2b;
            --sidebar-dark: #050d17;
            --primary: #0b4f7d;
            --primary-dark: #063353;
            --accent: #f39c12;
            --danger: #e74c3c;
            --text-main: #1f2933;
            --text-muted: #6b7280;
            --card-bg: #ffffff;
            --radius: 10px;
            --shadow: 0 4px 12px rgba(0,0,0,0.12);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            margin: 0;
            background: #f3f5fa;
            display: flex;
            color: var(--text-main);
        }

        /* Sidebar */
        .sidebar {
            width: 240px;
            background: linear-gradient(180deg, var(--sidebar-bg), var(--sidebar-dark));
            color: #ffffff;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            padding: 18px 16px 16px;
            box-shadow: 2px 0 10px rgba(0,0,0,0.35);
            display: flex;
            flex-direction: column;
        }

        .sidebar-title {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .sidebar-title img {
            height: 32px;
            margin-right: 8px;
            filter: brightness(0) invert(1); /* turn icon white */
        }

        .sidebar-title h2 {
            font-size: 17px;
            margin: 0;
            font-weight: 600;
            letter-spacing: 0.08em;
            text-transform: uppercase;
        }

        .profile {
            text-align: center;
            margin-bottom: 22px;
            padding-bottom: 16px;
            border-bottom: 1px solid rgba(148,163,184,0.4);
        }

        .profile img {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            border: 3px solid #fff;
        }

        .profile h3 {
            margin: 10px 0 0;
            font-size: 16px;
            font-weight: 600;
        }

        .profile p {
            font-size: 12px;
            color: #d1d5db;
            margin: 4px 0;
        }

        .profile span.role-badge {
            display: inline-block;
            font-size: 11px;
            background: #27ae60;
            padding: 3px 8px;
            border-radius: 999px;
            color: #fff;
            margin-top: 4px;
        }

        .menu {
            list-style: none;
            padding: 0;
            margin: 0;
            flex: 1;
        }

        .menu li {
            margin-bottom: 4px;
        }

        .menu a {
            display: block;
            padding: 10px 10px;
            border-radius: 8px;
            font-size: 14px;
            color: #e5e7eb;
            text-decoration: none;
            cursor: pointer;
            transition: background 0.2s, color 0.2s;
        }

        .menu a span.icon {
            margin-right: 6px;
        }

        .menu a:hover {
            background: rgba(59,130,246,0.18);
        }

        .menu a.active {
            background: rgba(15,118,219,0.8);
            color: #fff;
        }

        .menu .logout-link {
            margin-top: 10px;
            padding-top: 10px;
            border-top: 1px solid rgba(148,163,184,0.4);
        }

        .contact-block {
            margin-top: 6px;
            font-size: 13px;
            color: #d1d5db;
        }

        .contact-icons {
            margin-top: 6px;
        }

        .contact-icons a {
            display: inline-block;
            margin-right: 6px;
            margin-bottom: 4px;
        }

        .contact-icons img {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            transition: transform 0.3s;
        }

        .contact-icons img:hover {
            transform: scale(1.08);
        }

        /* Header - redesigned */
        .header {
            position: fixed;
            top: 0;
            left: 240px;
            right: 0;
            height: 64px;
            background: linear-gradient(90deg, var(--primary-dark), var(--primary));
            border-bottom: 1px solid rgba(255,255,255,0.06);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 24px;
            box-shadow: 0 4px 10px rgba(15,23,42,0.4);
            z-index: 10;
            color: #f9fafb;
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .header-icon {
            width: 32px;
            height: 32px;
            border-radius: 10px;
            background: rgba(15,23,42,0.22);
            border: 1px solid rgba(255,255,255,0.4);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            font-weight: 700;
        }

        .header-title {
            font-size: 18px;
            font-weight: 600;
            letter-spacing: 0.16em;
            text-transform: uppercase;
        }

        .header-subtitle {
            font-size: 11px;
            color: rgba(226,232,240,0.9);
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
        }

        .header-user-label {
            color: rgba(226,232,240,0.8);
        }

        .header-user-name {
            padding: 4px 10px;
            border-radius: 999px;
            background: rgba(15,23,42,0.25);
            border: 1px solid rgba(148,163,184,0.6);
            font-weight: 500;
        }

        /* Main content */
        .main {
            margin-left: 240px;
            margin-top: 64px; /* match header height */
            padding: 20px 24px;
            width: calc(100% - 240px);
        }

        .welcome {
            margin-bottom: 20px;
        }

        .welcome h2 {
            font-size: 20px;
            margin-bottom: 4px;
            color: var(--primary-dark);
        }

        .welcome p {
            font-size: 13px;
            color: var(--text-muted);
        }

        .grid {
            display: grid;
            grid-template-columns: minmax(0, 1.4fr) minmax(0, 1fr);
            gap: 18px;
            margin-bottom: 18px;
        }

        .card {
            background: var(--card-bg);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 16px 18px;
        }

        .card h3 {
            margin: 0 0 8px;
            font-size: 15px;
            color: #111827;
        }

        .card p {
            font-size: 13px;
            color: var(--text-muted);
        }

        .emergency-card {
            background: linear-gradient(135deg, #e74c3c, #c0392b);
            color: #fff;
        }

        .emergency-card p {
            color: #ffeaea;
            font-weight: 500;
        }

        .tips ul {
            margin: 0;
            padding-left: 18px;
            font-size: 13px;
            color: var(--text-muted);
        }

        .tips ul li {
            margin-bottom: 5px;
        }

        /* Panel iframe container */
        .panel-container {
            margin-top: 10px;
        }

        .panel-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 6px;
        }

        .panel-title {
            font-size: 14px;
            font-weight: 600;
            color: #111827;
        }

        .panel-subtitle {
            font-size: 12px;
            color: var(--text-muted);
        }

        .panel-frame-wrapper {
            background: var(--card-bg);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 0;
            overflow: hidden;
        }

        .panel-frame {
            width: 100%;
            height: 520px; /* adjust as needed */
            border: none;
            background: #f9fafb;
        }

        /* Inline File Complaint panel */
        .file-panel-inline {
            padding: 16px 18px 18px;
            display: none; /* hidden by default, shown when File a Complaint is clicked */
        }

        .file-panel-inline h3 {
            margin: 0 0 8px;
            font-size: 15px;
            color: var(--primary-dark);
        }

        .file-panel-inline p {
            font-size: 13px;
            color: var(--text-muted);
        }

        .track-btn {
            display: inline-block;
            margin-top: 10px;
            padding: 7px 12px;
            border-radius: 6px;
            background: #3498db;
            color: #fff;
            font-size: 13px;
            font-weight: 500;
            text-decoration: none;
        }

        .track-btn:hover {
            background: #2980b9;
        }

        @media (max-width: 900px) {
            .grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .sidebar {
                display: none;
            }
            .header {
                left: 0;
            }
            .main {
                margin-left: 0;
                width: 100%;
            }
        }
    </style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <div class="sidebar-title">
        <img src="https://cdn-icons-png.flaticon.com/512/2967/2967350.png" alt="Logo" class="logo-white">
        <h2>Online FIR</h2>
    </div>

    <!-- Profile Section (just display, no "My Profile" page) -->
    <div class="profile">
        <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="User">
        <h3><%= session.getAttribute("userName")%></h3>
        <span class="role-badge">Citizen</span>
    </div>

    <!-- Menu -->
    <ul class="menu">
        <li>
            <!-- File Complaint: show inline panel with button (NOT inside iframe) -->
            <a href="#"
               class="panel-link"
               data-mode="inline-file"
               data-title="File a Complaint"
               data-subtitle="Open the full complaint form in a new page.">
                <span class="icon">📌</span> File a Complaint
            </a>
        </li>
        <li>
            <!-- Track complaints inside panel (iframe) -->
            <a href="complaints/mine" target="panelFrame"
               class="panel-link active"
               data-title="Track My Complaints"
               data-subtitle="Check the status of your registered complaints.">
                <span class="icon">📑</span> Track My Complaints
            </a>
        </li>

        <li class="logout-link">
            <span>📧 Contact Admin</span>
            <div class="contact-block">
                <div class="contact-icons">
                    <a href="https://wa.me/+919970970761" target="_blank">
                        <img src="https://cdn-icons-png.flaticon.com/512/733/733585.png" alt="WhatsApp">
                    </a>
                    <a href="mailto:ubaidduddinahmad@gmail.com" target="_blank">
                        <img src="https://cdn-icons-png.flaticon.com/512/732/732200.png" alt="Gmail">
                    </a>
                    <a href="tel:+919970970761">
                        <img src="https://cdn-icons-png.flaticon.com/512/724/724664.png" alt="Call">
                    </a>
                </div>
            </div>
        </li>

        <li>
            <a href="logout">
                <span class="icon">🚪</span> Logout
            </a>
        </li>
    </ul>
</div>

<!-- Header (updated) -->
<div class="header">
    <div class="header-left">
        <div class="header-icon">FIR</div>
        <div>
            <div class="header-title">User Dashboard</div>
            <div class="header-subtitle">Online FIR Portal</div>
        </div>
    </div>
    <div class="header-right">
        <span class="header-user-label">Logged in as</span>
        <span class="header-user-name"><%= session.getAttribute("userName") %></span>
    </div>
</div>

<!-- Main content -->
<div class="main">
    <div class="welcome">
        <h2>Welcome, <%= session.getAttribute("userName")%> 👋</h2>
        <p>Use your dashboard to manage complaints, update your profile, and stay informed.</p>
    </div>

    <div class="grid">
        <div class="card emergency-card">
            <h3>🚨 Emergency Helpline</h3>
            <p>Police: 100 &nbsp;|&nbsp; Women Helpline: 1091 &nbsp;|&nbsp; Cyber Crime: 155260</p>
        </div>

        <div class="card tips">
            <h3>🔒 Crime Prevention Tips</h3>
            <ul>
                <li>Always keep your phone’s emergency numbers saved.</li>
                <li>Do not share OTPs or bank details with anyone.</li>
                <li>Install CCTV cameras around your residence if possible.</li>
                <li>Report suspicious activity immediately.</li>
            </ul>
        </div>
    </div>

    <!-- Panel with iframe + inline File Complaint panel -->
    <div class="panel-container">
        <div class="panel-header">
            <!-- DEFAULT TEXT NOW TRACKS COMPLAINTS, NOT MY PROFILE -->
            <div class="panel-title" id="panelTitle">Track My Complaints</div>
            <div class="panel-subtitle" id="panelSubtitle">Check the status of your registered complaints.</div>
        </div>
        <div class="panel-frame-wrapper">
            <!-- Iframe now only for tracking complaints -->
            <iframe
                src="complaints/mine"
                name="panelFrame"
                id="panelFrame"
                class="panel-frame"
            ></iframe>

            <!-- Inline File Complaint panel (shown when File a Complaint is clicked) -->
            <div id="filePanelInline" class="file-panel-inline">
                <h3>📌 File a New Complaint</h3>
                <p>
                    To submit a new complaint, click the button below. You will be taken to the full
                    complaint form where you can enter all the required details.
                </p>
                <a href="AddComplaintServlet" class="track-btn">
                    Open complaint form ➜
                </a>
            </div>
        </div>
    </div>
</div>

<script>
    const panelLinks = document.querySelectorAll('.panel-link');
    const panelTitle = document.getElementById('panelTitle');
    const panelSubtitle = document.getElementById('panelSubtitle');
    const filePanel = document.getElementById('filePanelInline');
    const iframe = document.getElementById('panelFrame');

    panelLinks.forEach(link => {
        link.addEventListener('click', function (e) {
            // Active state
            panelLinks.forEach(l => l.classList.remove('active'));
            this.classList.add('active');

            const title = this.getAttribute('data-title') || 'Dashboard';
            const subtitle = this.getAttribute('data-subtitle') || '';
            panelTitle.textContent = title;
            panelSubtitle.textContent = subtitle;

            const mode = this.getAttribute('data-mode');

            if (mode === 'inline-file') {
                // Show inline file panel, hide iframe
                e.preventDefault();
                if (iframe) iframe.style.display = 'none';
                if (filePanel) filePanel.style.display = 'block';
            } else {
                // For track: show iframe, hide inline file panel
                if (filePanel) filePanel.style.display = 'none';
                if (iframe) iframe.style.display = 'block';
                // Default behavior loads href into iframe (because of target="panelFrame")
            }
        });
    });
</script>

</body>
</html>
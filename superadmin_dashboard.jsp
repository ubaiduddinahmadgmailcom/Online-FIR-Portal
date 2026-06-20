<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Security Check
    if (!"SUPER_ADMIN".equals(String.valueOf(session.getAttribute("role")))) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
    String adminUser = (String) session.getAttribute("adminUser");
    if (adminUser == null) adminUser = "Super Admin";
%>
<%@ page import="java.sql.*" %>

<%
    int stationCount = 0;
    int userCount = 0; // change to activeUserCount if needed

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/online_fir_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
        String dbUser = "root";
        String dbPass = "9699397179";

        try (Connection con = DriverManager.getConnection(url, dbUser, dbPass)) {

            // count police stations
            try (PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM police_stations");
                 ResultSet rs1 = ps1.executeQuery()) {
                if (rs1.next()) {
                    stationCount = rs1.getInt(1);
                }
            }

            // count users (adjust query if you want only active users)
            String userSql = "SELECT COUNT(*) FROM users";
            // e.g. only active: String userSql = "SELECT COUNT(*) FROM users WHERE status = 'ACTIVE'";

            try (PreparedStatement ps2 = con.prepareStatement(userSql);
                 ResultSet rs2 = ps2.executeQuery()) {
                if (rs2.next()) {
                    userCount = rs2.getInt(1);
                }
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Super Admin Dashboard | FIR System</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --sidebar-width: 260px;
            --primary-color: #0d6efd;
            --secondary-bg: #f4f6f9;
            --text-color: #333;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--secondary-bg);
            overflow-x: hidden;
        }

        /* Sidebar Styling */
        #sidebar-wrapper {
            min-height: 100vh;
            margin-left: -var(--sidebar-width);
            width: var(--sidebar-width);
            background: #1e293b;
            color: #fff;
            transition: margin 0.25s ease-out;
            position: fixed;
            z-index: 1000;
        }

        #sidebar-wrapper .sidebar-heading {
            padding: 1.5rem 1.25rem;
            font-size: 1.4rem;
            font-weight: 600;
            background: #0f172a;
            border-bottom: 1px solid #334155;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        #sidebar-wrapper .list-group-item {
            background-color: transparent;
            color: #cbd5e1;
            border: none;
            padding: 15px 25px;
            font-size: 0.95rem;
            transition: all 0.3s;
        }

        #sidebar-wrapper .list-group-item:hover {
            background-color: #334155;
            color: #fff;
            padding-left: 30px; /* Slide effect */
        }

        #sidebar-wrapper .list-group-item.active-nav {
            background-color: var(--primary-color);
            color: white;
        }

        /* Page Content */
        #page-content-wrapper {
            width: 100%;
            margin-left: 0;
            transition: margin 0.25s ease-out;
            padding-left: var(--sidebar-width); /* Push content */
        }

        @media (max-width: 768px) {
            #sidebar-wrapper { margin-left: -var(--sidebar-width); }
            #page-content-wrapper { padding-left: 0; }
            body.toggled #sidebar-wrapper { margin-left: 0; }
        }

        /* Navbar */
        .navbar {
            background: #fff;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            padding: 15px 20px;
        }

        /* Welcome Banner */
        .welcome-card {
            background: linear-gradient(rgba(13, 110, 253, 0.85), rgba(13, 110, 253, 0.7)), 
                        url('https://images.unsplash.com/photo-1589829585413-56de8ae18c73?ixlib=rb-1.2.1&auto=format&fit=crop&w=1200&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            border-radius: 15px;
            padding: 40px;
            margin-bottom: 30px;
            box-shadow: 0 10px 20px rgba(13, 110, 253, 0.2);
        }

        /* Stats Cards */
        .stat-card {
            background: #fff;
            border-radius: 12px;
            border: none;
            padding: 25px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.04);
            transition: transform 0.3s;
            height: 100%;
            border-left: 5px solid transparent;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.1);
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            margin-bottom: 15px;
        }

        /* Specific Colors */
        .card-blue { border-left-color: #0d6efd; }
        .card-blue .stat-icon { background: #e7f1ff; color: #0d6efd; }
        
        .card-green { border-left-color: #198754; }
        .card-green .stat-icon { background: #d1e7dd; color: #198754; }

        .card-purple { border-left-color: #6f42c1; }
        .card-purple .stat-icon { background: #e0cffc; color: #6f42c1; }

        /* Action Cards */
        .action-card {
            cursor: pointer;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        .action-card .card {
            transition: 0.3s;
            border: 1px solid #e2e8f0;
        }
        .action-card:hover .card {
            border-color: var(--primary-color);
            background-color: #f8fafc;
        }

    </style>
</head>
<body>

    <div class="d-flex" id="wrapper">

        <!-- Sidebar -->
        <div id="sidebar-wrapper">
            <div class="sidebar-heading">
                <i class="fas fa-shield-alt"></i> FIR Admin
            </div>
            <div class="list-group list-group-flush mt-3">
                <a href="#" class="list-group-item list-group-item-action active-nav">
                    <i class="fas fa-tachometer-alt me-2"></i> Dashboard
                </a>
                <a href="superadmin/police-stations" class="list-group-item list-group-item-action">
                    <i class="fas fa-building me-2"></i> Police Stations
                </a>
                <a href="superadmin/users" class="list-group-item list-group-item-action">
                    <i class="fas fa-users-cog me-2"></i> User Management
                </a>
                
                <a href="logout" class="list-group-item list-group-item-action text-danger mt-5">
                    <i class="fas fa-sign-out-alt me-2"></i> Logout
                </a>
            </div>
        </div>
        <!-- /#sidebar-wrapper -->

        <!-- Page Content -->
        <div id="page-content-wrapper">

            <!-- Navbar -->
            <nav class="navbar navbar-expand-lg navbar-light">
                <div class="container-fluid">
                    <button class="btn btn-outline-primary" id="menu-toggle">
                        <i class="fas fa-bars"></i>
                    </button>

                    <div class="ms-auto d-flex align-items-center">
                        
                    </div>
                </div>
            </nav>

            <!-- Main Content Container -->
            <div class="container-fluid px-4 py-4">
                
                <!-- Welcome Banner -->
                <div class="welcome-card d-flex align-items-center justify-content-between">
                    <div>
                        <h2 class="fw-bold mb-2">Welcome back, Super Admin!</h2>
                        <p class="mb-0 opacity-75">Here is what's happening with the Police Stations and Users today.</p>
                        <div class="mt-4">
                            <button class="btn btn-light text-primary fw-bold px-4 rounded-pill shadow-sm" onclick="location.href='superadmin/police-stations'">View Stations</button>
                        </div>
                    </div>
                    <div class="d-none d-md-block opacity-75">
                        <i class="fas fa-gavel fa-5x"></i>
                    </div>
                </div>

                <!-- Stats Row (Mock Data) -->
               <div class="row g-4 mb-4">
    <div class="col-md-4">
        <div class="stat-card card-blue">
            <div class="d-flex justify-content-between">
                <div>
                    <div class="stat-icon"><i class="fas fa-building"></i></div>
                    <h6 class="text-muted text-uppercase mb-1">Police Stations</h6>
                    <h2 class="fw-bold text-dark mb-0"><%= stationCount %></h2>
                </div>
            </div>
        </div>
    </div>

    <div class="col-md-4">
        <div class="stat-card card-green">
            <div class="d-flex justify-content-between">
                <div>
                    <div class="stat-icon"><i class="fas fa-users"></i></div>
                    <h6 class="text-muted text-uppercase mb-1">Active Users</h6>
                    <h2 class="fw-bold text-dark mb-0"><%= userCount %></h2>
                </div>
            </div>
        </div>
    </div>
</div>

                <!-- Quick Actions Section -->
                <h5 class="mb-3 text-secondary fw-bold">Quick Management</h5>
                <div class="row g-4">
                    <div class="col-md-6">
                        <a href="superadmin/police-stations" class="action-card">
                            <div class="card shadow-sm p-3 h-100">
                                <div class="card-body d-flex align-items-center gap-3">
                                    <div class="bg-primary bg-opacity-10 p-3 rounded-circle text-primary">
                                        <i class="fas fa-landmark fa-2x"></i>
                                    </div>
                                    <div>
                                        <h5 class="card-title fw-bold mb-1">Manage Police Stations</h5>
                                        <p class="card-text text-muted small">Add, edit, or remove police station details and jurisdictions.</p>
                                    </div>
                                    <i class="fas fa-chevron-right ms-auto text-muted"></i>
                                </div>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-6">
                        <a href="superadmin/users" class="action-card">
                            <div class="card shadow-sm p-3 h-100">
                                <div class="card-body d-flex align-items-center gap-3">
                                    <div class="bg-success bg-opacity-10 p-3 rounded-circle text-success">
                                        <i class="fas fa-user-shield fa-2x"></i>
                                    </div>
                                    <div>
                                        <h5 class="card-title fw-bold mb-1">Manage System Users</h5>
                                        <p class="card-text text-muted small">Control user roles, permissions, and account statuses.</p>
                                    </div>
                                    <i class="fas fa-chevron-right ms-auto text-muted"></i>
                                </div>
                            </div>
                        </a>
                    </div>
                </div>

            </div>
        </div>
        <!-- /#page-content-wrapper -->
    </div>
    <!-- /#wrapper -->

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Sidebar Toggle Script -->
    <script>
        var el = document.getElementById("wrapper");
        var toggleButton = document.getElementById("menu-toggle");

        toggleButton.onclick = function () {
            el.classList.toggle("toggled");
        };
    </script>
</body>
</html>
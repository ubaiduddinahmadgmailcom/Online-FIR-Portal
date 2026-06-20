<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Station Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: 
                linear-gradient(rgba(26, 42, 58, 0.85), rgba(13, 27, 42, 0.9)),
                url('https://images.unsplash.com/photo-1521459467264-802e2ef3141f?auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            color: #fff;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .dashboard-container {
            width: 100%;
            max-width: 850px;
            background: rgba(255, 255, 255, 0.08);
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
            backdrop-filter : blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.15);
        }
        
        .dashboard-header {
            background: linear-gradient(90deg, #1e3c72 0%, #2a5298 100%);
            padding: 25px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #ffcc00;
        }
        
        .header-content h1 {
            font-size: 26px;
            font-weight: 700;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .header-content h1 i {
            color: #ffcc00;
        }
        
        .header-content p {
            font-size: 15px;
            opacity: 0.9;
        }
        
        .admin-info {
            display: flex;
            align-items: center;
            gap: 15px;
            background: rgba(0, 0, 0, 0.3);
            padding: 10px 20px;
            border-radius: 50px;
        }
        
        .admin-avatar {
            width: 45px;
            height: 45px;
            background: #ffcc00;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 20px;
            color: #1a2a3a;
        }
        
        .dashboard-body {
            padding: 40px 30px;
            text-align: center;
        }
        
        .welcome-section h2 {
            font-size: 22px;
            margin-bottom: 15px;
            color: #ffcc00;
        }
        
        .welcome-section p {
            font-size: 18px;
            line-height: 1.6;
        }
        
        .station-name {
            color: #ffcc00;
            font-weight: bold;
        }
        
        .action-buttons {
            margin-top: 35px;
            display: flex;
            gap: 20px;
            justify-content: center;
        }
        
        .btn {
            padding: 15px 30px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            min-width: 200px;
        }
        
        .btn-complaints {
            background: linear-gradient(90deg, #1e3c72, #2a5298);
            color: white;
        }
        
        .btn-complaints:hover {
            background: linear-gradient(90deg, #2a5298, #1e3c72);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(42, 82, 152, 0.5);
        }
        
        .btn-logout {
            background: linear-gradient(90deg, #c0392b, #e74c3c);
            color: white;
        }
        
        .btn-logout:hover {
            background: linear-gradient(90deg, #e74c3c, #c0392b);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(231, 76, 60, 0.5);
        }
        
        .footer {
            background: rgba(0, 0, 0, 0.4);
            padding: 12px;
            text-align: center;
            font-size: 14px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }
    </style>
</head>
<body>
<%
    if (!"STATION_ADMIN".equals(String.valueOf(session.getAttribute("role")))) {
        response.sendRedirect("login.jsp"); 
        return; 
    }
%>
    <div class="dashboard-container">
        <div class="dashboard-header">
            <div class="header-content">
                <h1><i class="fas fa-building-shield"></i> Station Admin Dashboard</h1>
                <p>Police Station Management System</p>
            </div>
            <div class="admin-info">
                <div class="admin-avatar">S</div>
                <div class="admin-details">
                    <h3><%= session.getAttribute("stationAdminUser") %></h3>
                </div>
            </div>
        </div>
        
        <div class="dashboard-body">
            <div class="welcome-section">
                <h2>Welcome Station Admin</h2>
                <p>You are logged in as <span class="admin-name"><%= session.getAttribute("stationAdminUser") %></span></p>
                <p>Station: <span class="station-name"><%= session.getAttribute("stationName") %></span></p>
            </div>
            
            <div class="action-buttons">
                <button class="btn btn-complaints" onclick="location.href='station/complaints'">
                    <i class="fas fa-list"></i> View Complaints
                </button>
                <button class="btn btn-logout" onclick="location.href='logout'">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </button>
            </div>
        </div>
        
        <div class="footer">
            <i class="fas fa-shield-alt"></i> Secure Police Station System
        </div>
    </div>
</body>
</html>

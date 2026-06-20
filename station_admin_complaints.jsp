<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaints Management - Police Station</title>
    <style>
        :root {
            --primary-blue: #1e40af;
            --dark-blue: #1e3a8a;
            --light-blue: #dbeafe;
            --white: #ffffff;
            --light-gray: #f8fafc;
            --border-gray: #e2e8f0;
            --text-gray: #64748b;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f1f5f9;
            color: #1f2937;
            line-height: 1.6;
        }
        
        .header {
            background: linear-gradient(135deg, var(--primary-blue), var(--dark-blue));
            color: white;
            padding: 1rem 2rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .page-title {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .page-title i {
            font-size: 24px;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .station-badge {
            background: rgba(255,255,255,0.2);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 14px;
        }
        
        .container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1rem;
        }
        
        .stats-bar {
            display: flex;
            gap: 1rem;
            margin-bottom: 1.5rem;
            flex-wrap: wrap;
        }
        
        .stat-card {
            background: white;
            padding: 1rem 1.5rem;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            flex: 1;
            min-width: 150px;
            border-left: 4px solid var(--primary-blue);
        }
        
        .stat-value {
            font-size: 1.8rem;
            font-weight: bold;
            color: var(--primary-blue);
        }
        
        .stat-label {
            font-size: 0.9rem;
            color: var(--text-gray);
        }
        
        .complaints-table-container {
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            overflow: hidden;
        }
        
        .table-header {
            padding: 1.5rem;
            border-bottom: 1px solid var(--border-gray);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .table-header h2 {
            color: var(--dark-blue);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th {
            background-color: var(--light-blue);
            color: var(--dark-blue);
            padding: 1rem;
            text-align: left;
            font-weight: 600;
            border-bottom: 1px solid var(--border-gray);
        }
        
        td {
            padding: 1rem;
            border-bottom: 1px solid var(--border-gray);
        }
        
        tr:hover {
            background-color: var(--light-gray);
        }
        
        .status-badge {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        
        .status-pending {
            background-color: #fef3c7;
            color: #d97706;
        }
        
        .status-in-progress {
            background-color: #dbeafe;
            color: var(--primary-blue);
        }
        
        .status-resolved {
            background-color: #d1fae5;
            color: #065f46;
        }
        
        .action-btn {
            display: inline-block;
            padding: 6px 12px;
            background: var(--primary-blue);
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 0.9rem;
            transition: background 0.3s;
        }
        
        .action-btn:hover {
            background: var(--dark-blue);
        }
        
        .footer-actions {
            margin-top: 1.5rem;
            display: flex;
            justify-content: space-between;
        }
        
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            transition: background 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-primary {
            background: var(--primary-blue);
            color: white;
        }
        
        .btn-primary:hover {
            background: var(--dark-blue);
        }
        
        .btn-secondary {
            background: var(--light-gray);
            color: var(--text-gray);
            border: 1px solid var(--border-gray);
        }
        
        .btn-secondary:hover {
            background: #e2e8f0;
        }
        
        .empty-state {
            text-align: center;
            padding: 3rem;
            color: var(--text-gray);
        }
        
        .empty-state i {
            font-size: 3rem;
            margin-bottom: 1rem;
            color: var(--border-gray);
        }
        
        @media (max-width: 768px) {
            .stats-bar {
                flex-direction: column;
            }
            
            .table-header {
                flex-direction: column;
                gap: 1rem;
                align-items: flex-start;
            }
            
            table {
                display: block;
                overflow-x: auto;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="header-content">
            <div class="page-title">
                <i class="fas fa-list-alt"></i>
                <h1>Complaints Management</h1>
            </div>
            <div class="user-info">
                <div class="station-badge">
                    <i class="fas fa-building"></i> <%= session.getAttribute("stationName")%>
                </div>
            </div>
        </div>
    </div>
   
        
        <!-- Complaints Table -->
        <div class="complaints-table-container">
            <div class="table-header">
                <h2>All Complaints</h2>
                <div>
                    <button class="btn btn-secondary">
                        <i class="fas fa-download"></i> Export
                    </button>
                </div>
            </div>
            
            <%
                java.util.List<String[]> list = (java.util.List<String[]>) request.getAttribute("list");
                if (list != null && !list.isEmpty()) {
            %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User</th>
                        <th>Category</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (String[] r : list) {
                            String statusClass = "";
                            if ("Pending".equals(r[3])) {
                                statusClass = "status-pending";
                            } else if ("In Progress".equals(r[3])) {
                                statusClass = "status-in-progress";
                            } else if ("Resolved".equals(r[3])) {
                                statusClass = "status-resolved";
                            }
                    %>
                    <tr>
                        <td>#<%= r[0]%></td>
                        <td><%= r[1]%></td>
                        <td><%= r[2]%></td>
                        <td><span class="status-badge <%= statusClass %>"><%= r[3]%></span></td>
                        <td>
                            <a href="complaint?complaintId=<%= r[0]%>" class="action-btn">
                                <i class="fas fa-eye"></i> View
                            </a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <% } else { %>
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <h3>No Complaints Found</h3>
                <p>There are currently no complaints registered at your station.</p>
            </div>
            <% } %>
        </div>
        
        <!-- Footer Actions -->
        <div class="footer-actions">
            <button class="btn btn-secondary" onclick="location.href = '../station_admin_dashboard.jsp'">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </button>
        </div>
    </div>

    <script>
        // Simple status color coding based on text
        document.querySelectorAll('.status-badge').forEach(badge => {
            const status = badge.textContent.toLowerCase();
            if (status.includes('pending')) {
                badge.className = 'status-badge status-pending';
            } else if (status.includes('progress')) {
                badge.className = 'status-badge status-in-progress';
            } else if (status.includes('resolved')) {
                badge.className = 'status-badge status-resolved';
            }
        });
    </script>
</body>
</html>
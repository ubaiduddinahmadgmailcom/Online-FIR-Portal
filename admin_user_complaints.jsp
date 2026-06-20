<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Complaints</title>
    <style>
        :root {
            --primary: #3498db;
            --primary-dark: #2980b9;
            --secondary: #2c3e50;
            --success: #27ae60;
            --danger: #e74c3c;
            --warning: #f39c12;
            --info: #17a2b8;
            --light: #ecf0f1;
            --dark: #34495e;
            --gray: #95a5a6;
            --border: #ddd;
            --shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            --radius: 6px;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            color: #333;
            line-height: 1.6;
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            overflow: hidden;
        }
        
        header {
            background: linear-gradient(to right, var(--secondary), var(--primary));
            color: white;
            padding: 25px 30px;
            position: relative;
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        h1 {
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 5px;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
            background: rgba(255, 255, 255, 0.15);
            padding: 8px 15px;
            border-radius: 30px;
        }
        
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 18px;
        }
        
        .complaint-count {
            background: rgba(255, 255, 255, 0.2);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 14px;
        }
        
        .table-container {
            overflow-x: auto;
            padding: 25px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 700px;
        }
        
        th {
            background-color: var(--light);
            color: var(--dark);
            font-weight: 600;
            text-align: left;
            padding: 15px;
            border-bottom: 2px solid var(--border);
            position: sticky;
            top: 0;
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid var(--border);
            transition: all 0.2s;
        }
        
        tr:hover td {
            background-color: #f8f9fa;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }
        
        .status {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            display: inline-block;
        }
        
        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }
        
        .status-in-progress {
            background-color: #cce7ff;
            color: #004085;
        }
        
        .status-resolved {
            background-color: #d4edda;
            color: #155724;
        }
        
        .status-closed {
            background-color: #f8d7da;
            color: #721c24;
        }
        
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: var(--radius);
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        
        .btn-primary {
            background-color: var(--primary);
            color: white;
        }
        
        .btn-primary:hover {
            background-color: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        .btn-secondary {
            background-color: var(--gray);
            color: white;
        }
        
        .btn-secondary:hover {
            background-color: #7f8c8d;
            transform: translateY(-2px);
        }
        
        .btn-view {
            background-color: transparent;
            color: var(--primary);
            border: 1px solid var(--primary);
            padding: 6px 12px;
            font-size: 13px;
        }
        
        .btn-view:hover {
            background-color: var(--primary);
            color: white;
        }
        
        .footer {
            padding: 20px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid var(--border);
            background-color: #f9f9f9;
        }
        
        .pagination {
            display: flex;
            gap: 5px;
        }
        
        .page-btn {
            width: 35px;
            height: 35px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid var(--border);
            background: white;
            border-radius: 4px;
            cursor: pointer;
            transition: all 0.2s;
        }
        
        .page-btn:hover {
            border-color: var(--primary);
        }
        
        .page-btn.active {
            background-color: var(--primary);
            color: white;
            border-color: var(--primary);
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: var(--gray);
        }
        
        .empty-state i {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.5;
        }
        
        .empty-state h3 {
            font-size: 22px;
            margin-bottom: 10px;
        }
        
        .filters {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        
        .filter-group {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        select, input {
            padding: 8px 12px;
            border: 1px solid var(--border);
            border-radius: var(--radius);
            font-size: 14px;
        }
        
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }
            
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .filters {
                flex-direction: column;
            }
            
            .footer {
                flex-direction: column;
                gap: 15px;
            }
            
            th, td {
                padding: 12px 10px;
            }
        }
        
        /* Status indicator */
        .status-indicator {
            display: inline-block;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            margin-right: 8px;
        }
        
        .indicator-pending { background-color: #ffc107; }
        .indicator-in-progress { background-color: #17a2b8; }
        .indicator-resolved { background-color: #28a745; }
        .indicator-closed { background-color: #dc3545; }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <div class="header-content">
                <div>
                    <h1>User Complaints</h1>
                    <div class="user-info">
                        <div class="user-avatar">
                            <% 
                                String userName = (String) request.getAttribute("userName");
                                if (userName != null && !userName.isEmpty()) {
                                    out.print(userName.charAt(0));
                                } else {
                                    out.print("U");
                                }
                            %>
                        </div>
                        <div>
                            <strong><%= userName != null ? userName : "User" %></strong>
                        </div>
                    </div>
                </div>
                <div class="complaint-count">
                    <% 
                        java.util.List<String[]> list = (java.util.List<String[]>) request.getAttribute("list");
                        int complaintCount = (list != null) ? list.size() : 0;
                    %>
                    <%= complaintCount %> Complaint<%= complaintCount != 1 ? "s" : "" %>
                </div>
            </div>
        </header>
        
        <div class="table-container">
            <% if (list != null && !list.isEmpty()) { %>
                <div class="filters">
                    <div class="filter-group">
                        <label for="statusFilter">Filter by Status:</label>
                        <select id="statusFilter">
                            <option value="all">All Statuses</option>
                            <option value="pending">Pending</option>
                            <option value="in-progress">In Progress</option>
                            <option value="resolved">Resolved</option>
                            <option value="closed">Closed</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label for="search">Search:</label>
                        <input type="text" id="search" placeholder="Search complaints...">
                    </div>
                </div>
                
                <table id="complaintsTable">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Category</th>
                            <th>Police Station</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (String[] r : list) { 
                            String statusClass = "";
                            String indicatorClass = "";
                            if (r[3] != null) {
                                String status = r[3].toLowerCase().replace(" ", "-");
                                statusClass = "status-" + status;
                                indicatorClass = "indicator-" + status;
                            }
                        %>
                            <tr>
                                <td><%= r[0] %></td>
                                <td><%= r[1] %></td>
                                <td><%= r[2] %></td>
                                <td>
                                    <span class="status-indicator <%= indicatorClass %>"></span>
                                    <span class="status <%= statusClass %>"><%= r[3] %></span>
                                </td>
                                <td>
                                    <a href="<%= request.getContextPath() %>/admin/complaint?complaintId=<%= r[0] %>" class="btn btn-view">View Details</a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <div class="empty-state">
                    <i>?</i>
                    <h3>No Complaints Found</h3>
                    <p>There are currently no complaints for this user.</p>
                </div>
            <% } %>
        </div>
        
        <div class="footer">
            <button onclick="history.back()" class="btn btn-secondary">? Back to Previous Page</button>
            
           
        </div>
    </div>
    
    <script>
        // Filter functionality
        document.getElementById('statusFilter').addEventListener('change', filterTable);
        document.getElementById('search').addEventListener('input', filterTable);
        
        function filterTable() {
            const statusFilter = document.getElementById('statusFilter').value;
            const searchTerm = document.getElementById('search').value.toLowerCase();
            const rows = document.querySelectorAll('#complaintsTable tbody tr');
            
            rows.forEach(row => {
                const status = row.cells[3].textContent.toLowerCase().replace(/\s+/g, '-');
                const rowText = row.textContent.toLowerCase();
                
                const statusMatch = statusFilter === 'all' || status.includes(statusFilter);
                const searchMatch = rowText.includes(searchTerm);
                
                if (statusMatch && searchMatch) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        }
        
        // Add row hover effects
        document.addEventListener('DOMContentLoaded', function() {
            const rows = document.querySelectorAll('tbody tr');
            rows.forEach(row => {
                row.addEventListener('mouseenter', function() {
                    this.style.transition = 'all 0.3s ease';
                });
            });
        });
        
        // Pagination buttons (visual only - functionality would need backend)
        document.querySelectorAll('.page-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                document.querySelectorAll('.page-btn').forEach(b => b.classList.remove('active'));
                this.classList.add('active');
            });
        });
    </script>
</body>
</html>
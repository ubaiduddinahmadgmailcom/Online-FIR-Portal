<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Management</title>
    <style>
        :root {
            --primary: #3498db;
            --primary-dark: #2980b9;
            --secondary: #2c3e50;
            --success: #27ae60;
            --danger: #e74c3c;
            --warning: #f39c12;
            --light: #ecf0f1;
            --dark: #34495e;
            --gray: #95a5a6;
            --border: #ddd;
            --shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f5f7fa;
            color: #333;
            line-height: 1.6;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 8px;
            box-shadow: var(--shadow);
            overflow: hidden;
        }
        
        header {
            background: linear-gradient(to right, var(--secondary), var(--primary));
            color: white;
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        h1 {
            font-size: 24px;
            font-weight: 600;
        }
        
        .user-count {
            background: rgba(255, 255, 255, 0.2);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 14px;
        }
        
        .table-container {
            overflow-x: auto;
            padding: 20px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 800px;
        }
        
        th {
            background-color: var(--light);
            color: var(--dark);
            font-weight: 600;
            text-align: left;
            padding: 15px;
            border-bottom: 2px solid var(--border);
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid var(--border);
            transition: background-color 0.2s;
        }
        
        tr:hover td {
            background-color: #f8f9fa;
        }
        
        .actions {
            display: flex;
            gap: 10px;
        }
        
        .btn {
            padding: 8px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }
        
        .btn-primary {
            background-color: var(--primary);
            color: white;
        }
        
        .btn-primary:hover {
            background-color: var(--primary-dark);
        }
        
        .btn-danger {
            background-color: var(--danger);
            color: white;
        }
        
        .btn-danger:hover {
            background-color: #c0392b;
        }
        
        .btn-secondary {
            background-color: var(--gray);
            color: white;
        }
        
        .btn-secondary:hover {
            background-color: #7f8c8d;
        }
        
        .footer {
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid var(--border);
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
        }
        
        .page-btn.active {
            background-color: var(--primary);
            color: white;
            border-color: var(--primary);
        }
        
        .empty-state {
            text-align: center;
            padding: 40px;
            color: var(--gray);
        }
        
        .empty-state i {
            font-size: 48px;
            margin-bottom: 15px;
            opacity: 0.5;
        }
        
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }
            
            header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .footer {
                flex-direction: column;
                gap: 15px;
            }
            
            th, td {
                padding: 10px;
            }
        }
        
        /* Confirmation dialog styling */
        .confirmation-dialog {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }
        
        .dialog-content {
            background: white;
            padding: 25px;
            border-radius: 8px;
            max-width: 400px;
            width: 90%;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        
        .dialog-buttons {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin-top: 20px;
        }
        
        .dialog-buttons button {
            min-width: 80px;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>User Management</h1>
            <div class="user-count">
                <% 
                    java.util.List<String[]> users = (java.util.List<String[]>) request.getAttribute("users");
                    int userCount = (users != null) ? users.size() : 0;
                %>
                <%= userCount %> Users
            </div>
        </header>
        
        <div class="table-container">
            <% if (users != null && !users.isEmpty()) { %>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Contact</th>
                            <th>City</th>
                            <th>State</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (String[] u : users) { %>
                            <tr>
                                <td><%= u[0] %></td>
                                <td><%= u[1] %></td>
                                <td><%= u[2] %></td>
                                <td><%= u[3] %></td>
                                <td><%= u[4] %></td>
                                <td><%= u[5] %></td>
                                <td>
                                    <div class="actions">
                                        <a href="<%= request.getContextPath() %>/admin/user-complaints?userId=<%= u[0] %>" class="btn btn-primary">View Complaints</a>


                                        <form method="post" action="<%= request.getContextPath() %>/users" style="display:inline" onsubmit="return confirmDelete(event, '<%= u[1] %>')">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="user_id" value="<%= u[0] %>">
                                            <button type="submit" class="btn btn-danger">Delete</button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <div class="empty-state">
                    <i>?</i>
                    <h3>No Users Found</h3>
                    <p>There are currently no users in the system.</p>
                </div>
            <% } %>
        </div>
        
        <div class="footer">
           <button onclick="location.href='<%= request.getContextPath() %>/admin_dashboard.jsp'" class="btn btn-secondary">Back to Dashboard</button>

            
            
        </div>
    </div>
    
    <!-- Confirmation Dialog -->
    <div class="confirmation-dialog" id="deleteDialog">
        <div class="dialog-content">
            <h3>Confirm Deletion</h3>
            <p id="dialogMessage">Are you sure you want to delete this user and all their complaints?</p>
            <div class="dialog-buttons">
                <button id="confirmDelete" class="btn btn-danger">Delete</button>
                <button id="cancelDelete" class="btn btn-secondary">Cancel</button>
            </div>
        </div>
    </div>
    
    <script>
        // Enhanced confirmation dialog
        let currentForm = null;
        
        function confirmDelete(event, userName) {
            event.preventDefault();
            currentForm = event.target;
            
            const dialog = document.getElementById('deleteDialog');
            const message = document.getElementById('dialogMessage');
            message.textContent = `Are you sure you want to delete user "${userName}" and all their complaints?`;
            
            dialog.style.display = 'flex';
        }
        
        document.getElementById('confirmDelete').addEventListener('click', function() {
            if (currentForm) {
                currentForm.submit();
            }
            document.getElementById('deleteDialog').style.display = 'none';
        });
        
        document.getElementById('cancelDelete').addEventListener('click', function() {
            document.getElementById('deleteDialog').style.display = 'none';
            currentForm = null;
        });
        
        // Close dialog when clicking outside
        document.getElementById('deleteDialog').addEventListener('click', function(e) {
            if (e.target === this) {
                this.style.display = 'none';
                currentForm = null;
            }
        });
        
        // Add subtle row highlighting on hover
        document.addEventListener('DOMContentLoaded', function() {
            const rows = document.querySelectorAll('tbody tr');
            rows.forEach(row => {
                row.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-2px)';
                    this.style.boxShadow = '0 4px 8px rgba(0,0,0,0.1)';
                });
                
                row.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                    this.style.boxShadow = 'none';
                });
            });
        });
    </script>
</body>
</html>
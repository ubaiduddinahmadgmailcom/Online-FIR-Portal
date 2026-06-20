<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Users Management</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f8f9fa;
            padding: 20px;
            color: #333;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .page-header {
            text-align: center;
            margin-bottom: 30px;
            padding: 20px;
        }

        .page-header h1 {
            color: #2c3e50;
            font-size: 2rem;
            margin-bottom: 10px;
        }

        .page-header p {
            color: #7f8c8d;
            font-size: 1.1rem;
        }

        .users-table {
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #34495e;
            color: white;
            padding: 15px 12px;
            text-align: left;
            font-weight: 600;
            border: none;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #ecf0f1;
        }

        tr:last-child td {
            border-bottom: none;
        }

        tr:hover {
            background: #f8f9fa;
        }

        .user-id {
            font-weight: bold;
            color: #2c3e50;
        }

        .user-email {
            color: #7f8c8d;
            font-size: 0.9rem;
        }

        .station-assigned {
            background: #d4edda;
            color: #155724;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.85rem;
        }

        .no-station {
            background: #f8d7da;
            color: #721c24;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.85rem;
        }

        .action-bar {
            text-align: center;
            padding: 20px;
        }

        .back-btn {
            background: #6c757d;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1rem;
            transition: background 0.3s;
        }

        .back-btn:hover {
            background: #5a6268;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #6c757d;
        }

        .empty-state h3 {
            margin-bottom: 10px;
            color: #495057;
        }
    </style>
</head>
<body>
    <%
        if (!"SUPER_ADMIN".equals(String.valueOf(session.getAttribute("role")))) {
            response.sendRedirect("../login.jsp");
            return;
        }
    %>
    
    <div class="container">
        <div class="page-header">
            <h1>Users & Police Stations</h1>
            <p>View user accounts and their nearest police stations</p>
        </div>

        <div class="users-table">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Location</th>
                        <th>Nearest Station</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        java.util.List<String[]> users = (java.util.List<String[]>) request.getAttribute("users");
                        if (users != null && !users.isEmpty()) {
                            for (String[] r : users) {
                    %>
                    <tr>
                        <td class="user-id"><%= r[0]%></td>
                        <td><%= r[1]%></td>
                        <td class="user-email"><%= r[2]%></td>
                        <td>
                            <%= (r[3] == null ? "" : r[3]) + ", " + (r[4] == null ? "" : r[4]) %>
                        </td>
                        <td>
                            <% if (r[6] != null && !r[6].toString().isEmpty()) { %>
                                <span class="station-assigned"><%= r[6]%></span>
                            <% } else { %>
                                <span class="no-station">Not assigned</span>
                            <% } %>
                        </td>
                    </tr>
                    <% 
                            }
                        } else { 
                    %>
                    <tr>
                        <td colspan="5" class="empty-state">
                            <h3>No Users Found</h3>
                            <p>There are no users in the system.</p>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <div class="action-bar">
            <button class="back-btn" onclick="location.href = '../superadmin_dashboard.jsp'">
                Back to Dashboard
            </button>
        </div>
    </div>
</body>
</html>
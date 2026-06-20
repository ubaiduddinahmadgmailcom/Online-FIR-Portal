<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #3498db;
            --primary-dark: #2980b9;
            --secondary: #2c3e50;
            --success: #27ae60;
            --danger: #e74c3c;
            --warning: #f39c12;
            --info: #17a2b8;
            --light: #f8f9fa;
            --dark: #343a40;
            --gray: #6c757d;
            --border: #dee2e6;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --radius: 8px;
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
        
        .complaint-id {
            background: rgba(255, 255, 255, 0.2);
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 16px;
            font-weight: 500;
        }
        
        .content {
            padding: 30px;
        }
        
        .card {
            background: white;
            border-radius: var(--radius);
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            margin-bottom: 25px;
            overflow: hidden;
            border: 1px solid var(--border);
        }
        
        .card-header {
            background-color: var(--light);
            padding: 15px 20px;
            border-bottom: 1px solid var(--border);
            font-weight: 600;
            color: var(--dark);
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .card-header .icon {
            font-size: 18px;
            width: 24px;
            text-align: center;
        }
        
        .card-body {
            padding: 20px;
        }
        
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .info-item {
            margin-bottom: 15px;
        }
        
        .info-label {
            font-weight: 600;
            color: var(--gray);
            font-size: 14px;
            margin-bottom: 5px;
            display: block;
        }
        
        .info-value {
            font-size: 16px;
            color: var(--dark);
        }
        
        .description-box {
            background: #f8f9fa;
            border-left: 4px solid var(--primary);
            padding: 15px;
            border-radius: 0 var(--radius) var(--radius) 0;
            margin: 15px 0;
            line-height: 1.5;
        }
        
        .translated-box {
            background: #fff3cd;
            border-left: 4px solid var(--warning);
            padding: 15px;
            border-radius: 0 var(--radius) var(--radius) 0;
            margin: 15px 0;
            font-style: italic;
            line-height: 1.5;
        }
        
        .image-gallery {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-top: 15px;
        }
        
        .image-container {
            position: relative;
            border-radius: var(--radius);
            overflow: hidden;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            border: 1px solid var(--border);
        }
        
        .image-container:hover {
            transform: translateY(-5px);
        }
        
        .image-container img {
            width: 180px;
            height: 180px;
            object-fit: cover;
            display: block;
        }
        
        .user-face {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid var(--primary);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        .map-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: var(--primary);
            color: white;
            padding: 10px 15px;
            border-radius: var(--radius);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
        }
        
        .map-link:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        .action-form {
            background: var(--light);
            padding: 25px;
            border-radius: var(--radius);
            margin-top: 30px;
            border: 1px solid var(--border);
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid var(--border);
            border-radius: var(--radius);
            font-size: 14px;
            resize: vertical;
            min-height: 100px;
            transition: border 0.3s;
            font-family: inherit;
        }
        
        textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: var(--radius);
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 8px;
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
        
        .btn-success {
            background-color: var(--success);
            color: white;
        }
        
        .btn-success:hover {
            background-color: #219653;
            transform: translateY(-2px);
        }
        
        .btn-danger {
            background-color: var(--danger);
            color: white;
        }
        
        .btn-danger:hover {
            background-color: #c0392b;
            transform: translateY(-2px);
        }
        
        .btn-secondary {
            background-color: var(--gray);
            color: white;
        }
        
        .btn-secondary:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
        }
        
        .footer {
            padding: 20px 30px;
            border-top: 1px solid var(--border);
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #f8f9fa;
        }
        
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }
            
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .content {
                padding: 20px;
            }
            
            .info-grid {
                grid-template-columns: 1fr;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
                justify-content: center;
            }
            
            .image-container img {
                width: 100%;
                max-width: 250px;
                height: auto;
            }
        }
        
        /* Status indicator */
        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
        }
        
        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }
        
        .status-accepted {
            background-color: #d4edda;
            color: #155724;
        }
        
        .status-rejected {
            background-color: #f8d7da;
            color: #721c24;
        }
        
        .status-inprogress {
            background-color: #cce7ff;
            color: #004085;
        }
        
        /* No images message */
        .no-images {
            text-align: center;
            padding: 20px;
            color: var(--gray);
            font-style: italic;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <div class="header-content">
                <div>
                    <h1>Complaint Details</h1>
                    <%
                        Map<String, String> c = (Map<String, String>) request.getAttribute("c");
                        int cid = Integer.parseInt(c.get("id"));
                        String status = c.get("status") != null ? c.get("status").toLowerCase() : "pending";
                    %>
                    <div class="complaint-id">Complaint #<%= cid %></div>
                </div>
                <div class="status-badge status-<%= status %>">
                    <i class="fas fa-circle" style="font-size: 8px;"></i>
                    <%= c.get("status") != null ? c.get("status") : "Pending" %>
                </div>
            </div>
        </header>
        
        <div class="content">
            <div class="card">
                <div class="card-header">
                    <div class="icon"><i class="fas fa-user"></i></div>
                    <div>User Information</div>
                </div>
                <div class="card-body">
                    <div class="info-grid">
                        <div class="info-item">
                            <span class="info-label">User Name</span>
                            <div class="info-value"><%= c.get("userName") %></div>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Email</span>
                            <div class="info-value"><%= c.get("email") %></div>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Contact</span>
                            <div class="info-value"><%= c.get("contact") %></div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <div class="icon"><i class="fas fa-clipboard-list"></i></div>
                    <div>Complaint Details</div>
                </div>
                <div class="card-body">
                    <div class="info-grid">
                        <div class="info-item">
                            <span class="info-label">Category</span>
                            <div class="info-value"><%= c.get("category") %></div>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Police Station</span>
                            <div class="info-value"><%= c.get("policeStation") %></div>
                        </div>
                    </div>
                    
                    <div class="info-item">
                        <span class="info-label">Description</span>
                        <div class="description-box"><%= c.get("description") %></div>
                    </div>
                    
                    <% if (c.get("translated_description") != null) { %>
                    <div class="info-item">
                        <span class="info-label">Translated Description (<%= c.get("translated_lang") %>)</span>
                        <div class="translated-box"><%= c.get("translated_description") %></div>
                    </div>
                    <% } %>
                </div>
            </div>
            
            <% if (c.get("user_face_image") != null) { %>
            <div class="card">
                <div class="card-header">
                    <div class="icon"><i class="fas fa-camera"></i></div>
                    <div>User Face Image</div>
                </div>
                <div class="card-body">
                    <img src="../<%= c.get("user_face_image") %>" alt="User Face" class="user-face" onerror="this.style.display='none'">
                </div>
            </div>
            <% } %>
            
            <div class="card">
                <div class="card-header">
                    <div class="icon"><i class="fas fa-images"></i></div>
                    <div>Crime Scene Images</div>
                </div>
                <div class="card-body">
                    <%
                        List<String> imgs = (List<String>) request.getAttribute("images");
                        if (imgs != null && !imgs.isEmpty()) {
                    %>
                    <div class="image-gallery">
                        <% for (String ip : imgs) { %>
                        <div class="image-container">
                            <img src="../<%= ip %>" alt="Crime Image" onerror="this.src='data:image/svg+xml;charset=utf-8,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%22180%22 height=%22180%22 viewBox=%220 0 180 180%22%3E%3Crect width=%22180%22 height=%22180%22 fill=%22%23F0F0F0%22/%3E%3Ctext x=%2250%25%22 y=%2250%25%22 dominant-baseline=%22middle%22 text-anchor=%22middle%22 fill=%22%23999%22 font-family=%22Arial, sans-serif%22 font-size=%2214%22%3EImage not found%3C/text%3E%3C/svg%3E'">
                        </div>
                        <% } %>
                    </div>
                    <% } else { %>
                    <div class="no-images">
                        <i class="fas fa-image" style="font-size: 48px; margin-bottom: 10px; opacity: 0.3;"></i>
                        <p>No crime scene images available</p>
                    </div>
                    <% } %>
                </div>
            </div>
            
            <% if (c.get("report_lat") != null && c.get("report_lng") != null) { %>
            <div class="card">
                <div class="card-header">
                    <div class="icon"><i class="fas fa-map-marker-alt"></i></div>
                    <div>Incident Location</div>
                </div>
                <div class="card-body">
                    <a target="_blank" href="https://www.google.com/maps?q=<%= c.get("report_lat") %>,<%= c.get("report_lng") %>" class="map-link">
                        <i class="fas fa-map"></i> Navigate to Incident Location
                    </a>
                </div>
            </div>
            <% } %>
            
            <div class="action-form">
                <h3><i class="fas fa-cog"></i> Admin Actions</h3>
                <form method="post" action="complaint/action" id="actionForm">
                    <input type="hidden" name="complaint_id" value="<%= cid %>">
                    
                    <div class="form-group">
                        <label for="admin_message" class="info-label">Message to User</label>
                        <textarea name="admin_message" id="admin_message" placeholder="Enter a message to the user (this will be displayed in the header)"><%= c.get("admin_message") == null ? "" : c.get("admin_message") %></textarea>
                    </div>
                    
                    <div class="action-buttons">
                        <button type="submit" name="action" value="accept" class="btn btn-success">
                            <i class="fas fa-check"></i> Accept Complaint
                        </button>
                        <button type="submit" name="action" value="reject" class="btn btn-danger" onclick="return confirmAction('reject')">
                            <i class="fas fa-times"></i> Reject Complaint
                        </button>
                        <button type="submit" name="action" value="delete" class="btn btn-secondary" onclick="return confirmAction('delete')">
                            <i class="fas fa-trash"></i> Delete Complaint
                        </button>
                    </div>
                </form>
            </div>
        </div>
        
        <div class="footer">
            <button onclick="history.back()" class="btn btn-secondary">
                <i class="fas fa-arrow-left"></i> Back to Previous Page
            </button>
            <div class="complaint-meta">
                Complaint ID: <strong>#<%= cid %></strong>
            </div>
        </div>
    </div>
    
    <script>
        function confirmAction(action) {
            let message = "";
            if (action === 'delete') {
                message = "Are you sure you want to delete this complaint? This action cannot be undone.";
            } else if (action === 'reject') {
                message = "Are you sure you want to reject this complaint?";
            }
            
            if (message && !confirm(message)) {
                return false;
            }
            return true;
        }
        
        // Add confirmation for accept action if needed
        document.querySelector('button[value="accept"]').addEventListener('click', function(e) {
            if (!confirm("Are you sure you want to accept this complaint?")) {
                e.preventDefault();
            }
        });
        
        // Image error handling
        document.addEventListener('DOMContentLoaded', function() {
            const images = document.querySelectorAll('img');
            images.forEach(img => {
                img.addEventListener('error', function() {
                    this.src = 'data:image/svg+xml;charset=utf-8,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%22180%22 height=%22180%22 viewBox=%220 0 180 180%22%3E%3Crect width=%22180%22 height=%22180%22 fill=%22%23F0F0F0%22/%3E%3Ctext x=%2250%25%22 y=%2250%25%22 dominant-baseline=%22middle%22 text-anchor=%22middle%22 fill=%22%23999%22 font-family=%22Arial, sans-serif%22 font-size=%2214%22%3EImage not found%3C/text%3E%3C/svg%3E';
                    this.alt = 'Image not available';
                });
            });
        });
    </script>
</body>
</html>
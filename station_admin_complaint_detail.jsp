<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Complaint Details - Police Station</title>
        <style>
            :root {
                --primary-blue: #1e40af;
                --light-blue: #3b82f6;
                --dark-blue: #1e3a8a;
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
                font-family: 'Segoe UI', system-ui, sans-serif;
            }

            body {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                padding: 20px;
            }

            .container {
                max-width: 1200px;
                margin: 0 auto;
            }

            .complaint-card {
                background: var(--white);
                border-radius: 16px;
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
                overflow: hidden;
                position: relative;
            }

            .header {
                background: linear-gradient(135deg, var(--primary-blue), var(--dark-blue));
                color: var(--white);
                padding: 30px;
                position: relative;
            }

            .header::after {
                content: '';
                position: absolute;
                bottom: -10px;
                left: 0;
                width: 100%;
                height: 20px;
                background: var(--white);
                border-radius: 50% 50% 0 0;
            }

            .user-profile {
                position: absolute;
                top: 20px;
                right: 30px;
                text-align: center;
                z-index: 10;
            }

            .profile-image {
                width: 100px;
                height: 100px;
                border-radius: 50%;
                border: 4px solid var(--white);
                object-fit: cover;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
                background: var(--light-gray);
            }

            .profile-placeholder {
                width: 100px;
                height: 100px;
                border-radius: 50%;
                border: 4px solid var(--white);
                background: var(--light-gray);
                display: flex;
                align-items: center;
                justify-content: center;
                color: var(--text-gray);
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            }

            .profile-name {
                margin-top: 8px;
                font-size: 0.9rem;
                font-weight: 600;
                color: var(--white);
                text-shadow: 0 2px 4px rgba(0, 0, 0, 0.5);
                background: rgba(0, 0, 0, 0.3);
                padding: 4px 8px;
                border-radius: 12px;
                backdrop-filter: blur(10px);
            }

            .case-id {
                font-size: 2rem;
                font-weight: 700;
                margin-bottom: 8px;
            }

            .station-name {
                font-size: 1.1rem;
                opacity: 0.9;
            }

            .content {
                padding: 40px;
            }

            .grid-layout {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 40px;
                margin-bottom: 40px;
            }

            .info-section {
                background: var(--light-gray);
                padding: 25px;
                border-radius: 12px;
                border-left: 4px solid var(--primary-blue);
            }

            .section-title {
                font-size: 1.3rem;
                color: var(--dark-blue);
                margin-bottom: 20px;
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .info-item {
                display: flex;
                margin-bottom: 15px;
                padding-bottom: 15px;
                border-bottom: 1px solid var(--border-gray);
            }

            .info-label {
                font-weight: 600;
                color: var(--text-gray);
                min-width: 120px;
            }

            .info-value {
                color: #1f2937;
                flex: 1;
            }

            .description-box {
                background: var(--light-gray);
                padding: 25px;
                border-radius: 12px;
                margin-bottom: 30px;
                line-height: 1.6;
            }

            .translation-box {
                background: #f0f9ff;
                border-left: 4px solid var(--light-blue);
                padding: 20px;
                border-radius: 8px;
                margin-top: 15px;
            }

            .media-section {
                margin: 30px 0;
            }

            .media-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 20px;
                margin-top: 15px;
            }

            .media-card {
                background: var(--white);
                border: 1px solid var(--border-gray);
                border-radius: 12px;
                padding: 15px;
                text-align: center;
                transition: transform 0.2s, box-shadow 0.2s;
                display: flex;
                flex-direction: column;
                height: 100%;
            }

            .media-card:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            }

            .media-image-container {
                flex: 1;
                display: flex;
                align-items: center;
                justify-content: center;
                margin-bottom: 10px;
                min-height: 200px;
                overflow: hidden;
                border-radius: 8px;
                background: var(--light-gray);
            }

            .media-image {
                width: 100%;
                height: 100%;
                max-height: 250px;
                object-fit: contain;
                border-radius: 8px;
            }

            .media-label {
                font-size: 0.9rem;
                color: var(--text-gray);
                font-weight: 500;
                margin-top: auto;
            }

            .action-section {
                background: var(--light-gray);
                padding: 30px;
                border-radius: 12px;
                margin-top: 30px;
            }

            .action-title {
                font-size: 1.3rem;
                color: var(--dark-blue);
                margin-bottom: 20px;
            }

            .message-input {
                width: 100%;
                padding: 15px;
                border: 2px solid var(--border-gray);
                border-radius: 8px;
                font-size: 1rem;
                resize: vertical;
                min-height: 100px;
                margin-bottom: 20px;
                transition: border-color 0.3s;
            }

            .message-input:focus {
                outline: none;
                border-color: var(--primary-blue);
            }

            .action-buttons {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
                gap: 15px;
            }

            .btn {
                padding: 12px 24px;
                border: none;
                border-radius: 8px;
                font-size: 1rem;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
            }

            .btn-accept {
                background: var(--success);
                color: var(--white);
            }

            .btn-accept:hover {
                background: #0da271;
                transform: translateY(-2px);
            }

            .btn-reject {
                background: var(--danger);
                color: var(--white);
            }

            .btn-reject:hover {
                background: #dc2626;
                transform: translateY(-2px);
            }

            .btn-delete {
                background: #6b7280;
                color: var(--white);
            }

            .btn-delete:hover {
                background: #4b5563;
                transform: translateY(-2px);
            }

            .btn-back {
                background: transparent;
                border: 2px solid var(--primary-blue);
                color: var(--primary-blue);
            }

            .btn-back:hover {
                background: var(--primary-blue);
                color: var(--white);
                transform: translateY(-2px);
            }

            .map-link {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                color: var(--primary-blue);
                text-decoration: none;
                font-weight: 600;
                padding: 10px 15px;
                border: 2px solid var(--primary-blue);
                border-radius: 8px;
                transition: all 0.3s;
                margin-top: 10px;
            }

            .map-link:hover {
                background: var(--primary-blue);
                color: var(--white);
            }

            .status-badge {
                display: inline-block;
                padding: 6px 12px;
                border-radius: 20px;
                font-size: 0.9rem;
                font-weight: 600;
                margin-left: 10px;
            }

            .status-pending {
                background: #fef3c7;
                color: #d97706;
            }

            .status-resolved {
                background: #d1fae5;
                color: #065f46;
            }

            @media (max-width: 768px) {
                .grid-layout {
                    grid-template-columns: 1fr;
                    gap: 20px;
                }

                .content {
                    padding: 20px;
                }

                .action-buttons {
                    grid-template-columns: 1fr;
                }

                .media-grid {
                    grid-template-columns: 1fr;
                }

                .user-profile {
                    position: relative;
                    top: 0;
                    right: 0;
                    margin-bottom: 20px;
                    text-align: center;
                }

                .header {
                    text-align: center;
                    padding: 20px;
                }

                .media-image-container {
                    min-height: 180px;
                }

                .media-image {
                    max-height: 200px;
                }
            }
        </style>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>
    <body>
        <%
            Map complaint = (Map) request.getAttribute("complaint");
            if (complaint == null || complaint.isEmpty()) {
                out.print("<div class='container'><div class='complaint-card' style='text-align: center; padding: 40px;'><h2>Complaint Not Found</h2></div></div>");
                return;
            }
            int cid = (Integer) complaint.get("complaint_id");
        %>

        <div class="container">
            <div class="complaint-card">
                <!-- Header with Profile Picture -->
                <div class="header">
                    <div class="user-profile">
                        <% if (complaint.get("user_face_image") != null) {%>
                        <img src="../<%= complaint.get("user_face_image")%>" 
                             alt="User Profile" 
                             class="profile-image"
                             onerror="this.style.display='none'; document.getElementById('profile-placeholder').style.display='flex';">
                        <div id="profile-placeholder" class="profile-placeholder" style="display: none;">
                            <i class="fas fa-user" style="font-size: 2rem;"></i>
                        </div>
                        <% } else { %>
                        <div class="profile-placeholder">
                            <i class="fas fa-user" style="font-size: 2rem;"></i>
                        </div>
                        <% }%>
                        <div class="profile-name"><%= complaint.get("uname")%></div>
                    </div>

                    <div class="case-id">
                        Complaint #<%= cid%>
                        <span class="status-badge status-pending"><%= complaint.get("status")%></span>
                    </div>
                    <div class="station-name"><%= complaint.get("station_name")%></div>
                </div>

                <!-- Content -->
                <div class="content">
                    <!-- User and Complaint Info -->
                    <div class="grid-layout">
                        <div class="info-section">
                            <h3 class="section-title">
                                <i class="fas fa-user-circle"></i>
                                User Information
                            </h3>
                            <div class="info-item">
                                <span class="info-label">Name:</span>
                                <span class="info-value"><%= complaint.get("uname")%></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Email:</span>
                                <span class="info-value"><%= complaint.get("email")%></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Contact:</span>
                                <span class="info-value"><%= complaint.get("contact")%></span>
                            </div>
                        </div>

                        <div class="info-section">
                            <h3 class="section-title">
                                <i class="fas fa-info-circle"></i>
                                Complaint Details
                            </h3>
                            <div class="info-item">
                                <span class="info-label">Category:</span>
                                <span class="info-value"><%= complaint.get("category")%></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Status:</span>
                                <span class="info-value"><%= complaint.get("status")%></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Station:</span>
                                <span class="info-value"><%= complaint.get("station_name")%></span>
                            </div>
                            <%
                                String lat = complaint.get("report_lat") != null
                                        ? complaint.get("report_lat").toString().trim()
                                        : null;

                                String lng = complaint.get("report_lng") != null
                                        ? complaint.get("report_lng").toString().trim()
                                        : null;
                            %>

                            <% if (lat != null && lng != null && !lat.isEmpty() && !lng.isEmpty()) {%>
                            <div class="info-item">
                                <a class="map-link" target="_blank"
                                   href="https://www.google.com/maps/search/?api=1&query=<%= lat%>,<%= lng%>">
                                    <i class="fas fa-map-marker-alt"></i>
                                    View Location on Map
                                </a>
                            </div>
                            <% } else { %>
                            <p style="color:red;">Location not available</p>
                            <% }%>

                        </div>
                    </div>

                    <!-- Description -->
                    <div class="description-box">
                        <h3 class="section-title">
                            <i class="fas fa-align-left"></i>
                            Incident Description
                        </h3>
                        <p><%= complaint.get("description")%></p>

                        <% if (complaint.get("translated_description") != null) {%>
                        <div class="translation-box">
                            <h4 style="color: var(--light-blue); margin-bottom: 10px;">
                                <i class="fas fa-language"></i>
                                Translated Description (<%= complaint.get("translated_lang")%>)
                            </h4>
                            <p style="font-style: italic;"><%= complaint.get("translated_description")%></p>
                        </div>
                        <% } %>
                    </div>

                    <!-- Crime Scene Images -->
                    <div class="media-section">
                        <h3 class="section-title">
                            <i class="fas fa-images"></i>
                            Crime Scene Evidence
                        </h3>

                        <%
                            List<String> imgs = (List<String>) request.getAttribute("images");
                            if (imgs != null && !imgs.isEmpty()) {
                        %>
                        <div class="media-grid">
                            <% for (String ip : imgs) {%>
                            <div class="media-card">
                                <div class="media-image-container">
                                    <img src="../<%= ip%>" 
                                         alt="Crime Scene Evidence" 
                                         class="media-image"
                                         onerror="this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgdmlld0JveD0iMCAwIDIwMCAyMDAiIGZpbGw9Im5vbmUiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+CjxyZWN0IHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIiBmaWxsPSIjZjhmYWZjIi8+CjxjaXJjbGUgY3g9IjEwMCIgY3k9IjgwIiByPSIyMCIgZmlsbD0iI2UyZThmMCIvPgo8cmVjdCB4PSI2MCIgeT0iMTEwIiB3aWR0aD0iODAiIGhlaWdodD0iOCIgb3BhY2l0eT0iMC42IiByeD0iNCIgZmlsbD0iI2UyZThmMCIvPgo8L3N2Zz4K'">
                                </div>
                                <div class="media-label">Evidence Photo</div>
                            </div>
                            <% } %>
                        </div>
                        <% } else { %>
                        <div class="media-card" style="grid-column: 1 / -1; text-align: center; padding: 40px;">
                            <div class="media-image-container">
                                <i class="fas fa-camera-slash" style="font-size: 3rem; color: var(--border-gray);"></i>
                            </div>
                            <div class="media-label">No crime scene images available</div>
                        </div>
                        <% }%>
                    </div>

                    <!-- Action Section -->
                    <div class="action-section">
                        <h3 class="action-title">Admin Actions</h3>
                        <form method="post" action="complaint/action">
                            <input type="hidden" name="complaint_id" value="<%= cid%>">

                            <textarea name="admin_message" class="message-input" 
                                      placeholder="Enter message to display to user..."><%= complaint.get("admin_message") == null ? "" : complaint.get("admin_message")%></textarea>

                            <div class="action-buttons">
                                <button class="btn btn-accept" name="action" value="accept" type="submit">
                                    <i class="fas fa-check"></i> Accept
                                </button>
                                <button class="btn btn-reject" name="action" value="reject" type="submit">
                                    <i class="fas fa-times"></i> Reject
                                </button>
                                <button class="btn btn-delete" name="action" value="delete" type="submit"
                                        onclick="return confirm('Are you sure you want to delete this complaint? This action cannot be undone.')">
                                    <i class="fas fa-trash"></i> Delete
                                </button>
                                <button class="btn btn-back" type="button" onclick="history.back()">
                                    <i class="fas fa-arrow-left"></i> Back
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>
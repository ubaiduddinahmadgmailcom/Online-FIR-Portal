<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Complaint Details</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f0f2f5;
        margin: 0;
        padding: 0;
    }

    header {
        background: linear-gradient(90deg, #1f4037, #99f2c8);
        color: white;
        padding: 20px;
        font-size: 26px;
        font-weight: bold;
        text-align: center;
        box-shadow: 0 3px 6px rgba(0,0,0,0.2);
    }

    .container {
        max-width: 1000px;
        margin: 30px auto;
        background: white;
        border-radius: 12px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        padding: 25px;
    }

    h3 {
        color: #2c3e50;
        margin-bottom: 10px;
        border-bottom: 2px solid #16a085;
        padding-bottom: 5px;
    }

    .status {
        display: inline-block;
        padding: 6px 14px;
        background-color: #e67e22;
        color: white;
        font-weight: bold;
        border-radius: 20px;
        margin-bottom: 15px;
    }

    .admin-msg {
        background-color: #dff9fb;
        padding: 8px;
        border-radius: 6px;
        margin-top: 10px;
        font-style: italic;
    }

    .details-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px;
        margin-top: 20px;
    }

    .details-left, .details-right {
        background: #f9f9f9;
        padding: 15px;
        border-radius: 8px;
        box-shadow: 0 2px 6px rgba(0,0,0,0.05);
    }

    .details-left img.user-face {
        width: 150px;
        height: 150px;
        border-radius: 50%;
        border: 3px solid #16a085;
        object-fit: cover;
        display: block;
        margin-bottom: 15px;
    }

   /* Crime Images */
.crime-images {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
    gap: 10px;
    margin-top: 15px;
}

.crime-images img {
    width: 100%;
    height: auto; /* changed from fixed 120px */
    object-fit: contain; /* show full image without cutting */
    border-radius: 8px;
    border: 1px solid #ccc;
    transition: transform 0.2s ease;
}

.crime-images img:hover {
    transform: scale(1.05);
    border-color: #16a085;
}


    .action-buttons {
        margin-top: 25px;
        display: flex;
        justify-content: flex-end;
        gap: 10px;
    }

    .action-buttons button {
        padding: 10px 18px;
        border: none;
        border-radius: 6px;
        font-weight: bold;
        cursor: pointer;
        transition: all 0.2s ease;
    }

    .edit-btn { background-color: #f39c12; color: white; }
    .edit-btn:hover { background-color: #d68910; }

    .delete-btn { background-color: #e74c3c; color: white; }
    .delete-btn:hover { background-color: #c0392b; }

    .close-btn { background-color: #7f8c8d; color: white; }
    .close-btn:hover { background-color: #616a6b; }

    p {
        margin: 6px 0;
        color: #34495e;
    }

    @media(max-width:800px) {
        .details-grid { grid-template-columns: 1fr; }
        .details-left, .details-right { text-align: center; }
        .details-left img.user-face { margin: 0 auto 15px; }
    }

</style>
</head>
<body>

<header>Complaint Details</header>

<div class="container">

<%
    int complaintId = (Integer) request.getAttribute("complaintId");
    String status = (String) request.getAttribute("status");
    String category = (String) request.getAttribute("category");
    String stationName = (String) request.getAttribute("stationName");
    String description = (String) request.getAttribute("description");
    String translatedDescription = (String) request.getAttribute("translatedDescription");
    String translatedLang = (String) request.getAttribute("translatedLang");
    String adminMessage = (String) request.getAttribute("adminMessage");
    String userFaceImage = (String) request.getAttribute("userFaceImage");
    List<String> images = (List<String>) request.getAttribute("images");
%>

<div class="status"><%= status %></div>
<% if(adminMessage != null && !adminMessage.isEmpty()) { %>
    <div class="admin-msg"><marquee behavior="scroll" direction="left"><%= adminMessage %></marquee></div>
<% } %>

<h3>Complaint Information</h3>

<div class="details-grid">
    <div class="details-left">
        <h4>User Face</h4>
        <% if(userFaceImage != null && !userFaceImage.isEmpty()) { %>
            <img class="user-face" src="<%= request.getContextPath() + "/" + userFaceImage %>">
        <% } %>
        <p><strong>Category:</strong> <%= category %></p>
        <p><strong>Police Station:</strong> <%= stationName %></p>
        <p><strong>Description:</strong> <%= description %></p>
        <% if(translatedDescription != null && !translatedDescription.isEmpty()) { %>
            <p><strong>Translated (<%= translatedLang %>):</strong> <em><%= translatedDescription %></em></p>
        <% } %>
    </div>

    <div class="details-right">
        <h4>Crime Images</h4>
        <div class="crime-images">
        <% if(images != null) {
            for(String img : images) { %>
                <img src="<%= request.getContextPath() + "/" + img %>">
        <%  }
        } %>
        </div>
    </div>
</div>

<div class="action-buttons">
    <% if("Pending".equalsIgnoreCase(status)) { %>
        <form method="post" action="update">
    <input type="hidden" name="complaint_id" value="<%= complaintId %>">
    New Description:<br>
    <textarea name="description" rows="4"><%= description %></textarea><br>
    <button type="submit">Save Changes</button>
</form>

        <form method="post" action="delete" class="d-inline" onsubmit="return confirm('Delete this complaint?');">
            <input type="hidden" name="complaint_id" value="<%= complaintId %>">
            <button type="submit" class="delete-btn">Delete</button>
        </form>
    <% } %>
    <button class="close-btn" onclick="history.back()">Close</button>
</div>

</div>
</body>
</html>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Police Station Details</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f5;
        margin: 20px;
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 30px;
    }

    .station-card {
        max-width: 750px;
        margin: 0 auto;
        background-color: #fff;
        padding: 25px 30px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    .section-title {
        font-weight: bold;
        color: #222;
        margin-top: 15px;
        margin-bottom: 10px;
        border-bottom: 1px solid #eee;
        padding-bottom: 4px;
    }

    .station-form {
        margin-top: 10px;
    }

    .form-row {
        display: flex;
        gap: 20px;
        flex-wrap: wrap;
    }

    .form-group {
        flex: 1 1 45%;
        margin-bottom: 15px;
    }

    .form-group-full {
        flex: 1 1 100%;
        margin-bottom: 15px;
    }

    label {
        display: block;
        font-size: 13px;
        font-weight: 600;
        color: #444;
        margin-bottom: 4px;
    }

    input, textarea {
        width: 100%;
        padding: 8px 10px;
        font-size: 14px;
        border-radius: 5px;
        border: 1px solid #ccc;
        box-sizing: border-box;
        background-color: #f9f9f9;
    }

    input[readonly], textarea[readonly] {
        background-color: #f3f3f3;
        color: #555;
    }

    textarea {
        resize: vertical;
        min-height: 60px;
    }

    .maps-link {
        font-size: 14px;
        color: #007bff;
        text-decoration: none;
    }

    .maps-link:hover {
        text-decoration: underline;
    }

    .form-actions {
        margin-top: 20px;
        text-align: right;
    }

    button {
        padding: 10px 20px;
        font-size: 14px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        background-color: #007bff;
        color: white;
        transition: background-color 0.3s;
    }

    button:hover {
        background-color: #0056b3;
    }

    @media (max-width: 600px) {
        .station-card {
            padding: 20px 15px;
        }
        .form-row {
            flex-direction: column;
        }
        .form-group, .form-group-full {
            flex: 1 1 100%;
        }
        .form-actions {
            text-align: center;
        }
        button {
            width: 100%;
        }
    }
</style>
</head>
<body>

<%
    if (!"SUPER_ADMIN".equals(String.valueOf(session.getAttribute("role")))) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String[] srs = (String[]) request.getAttribute("station");
    if (srs == null) {
        out.print("<p style='text-align:center;'>Police Station Not Found</p>");
        return;
    }
    Integer cnt = (Integer) request.getAttribute("complaintCount");
%>

<h2>Police Station Details</h2>

<div class="station-card">
    <!-- You can set action/method later if you want to make this editable -->
    <form class="station-form" action="#" method="post">
        
        <!-- Basic Info -->
        <div class="section-title">Basic Info</div>
        <div class="form-row">
            <div class="form-group">
                <label for="stationId">ID</label>
                <input type="text" id="stationId" name="stationId"
                       value="<%= srs[0] %>" readonly>
            </div>
            <div class="form-group">
                <label for="stationCode">Code</label>
                <input type="text" id="stationCode" name="stationCode"
                       value="<%= srs[1] != null ? srs[1] : "N/A" %>" readonly>
            </div>
        </div>

        <div class="form-row">
            <div class="form-group-full">
                <label for="stationName">Name</label>
                <input type="text" id="stationName" name="stationName"
                       value="<%= srs[2] %>" readonly>
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="stationType">Type</label>
                <input type="text" id="stationType" name="stationType"
                       value="<%= srs[6] != null ? srs[6] : "N/A" %>" readonly>
            </div>
        </div>

        <!-- Address -->
        <div class="section-title">Address</div>
        <div class="form-row">
            <div class="form-group-full">
                <label for="address">Address</label>
                <textarea id="address" name="address" readonly><%= srs[7] != null ? srs[7] : "" %></textarea>
            </div>
        </div>
        <div class="form-row">
            <div class="form-group">
                <label for="city">City</label>
                <input type="text" id="city" name="city"
                       value="<%= srs[3] != null ? srs[3] : "" %>" readonly>
            </div>
            <div class="form-group">
                <label for="state">State</label>
                <input type="text" id="state" name="state"
                       value="<%= srs[4] != null ? srs[4] : "" %>" readonly>
            </div>
            <div class="form-group">
                <label for="pin">PIN Code</label>
                <input type="text" id="pin" name="pin"
                       value="<%= srs[8] != null ? srs[8] : "" %>" readonly>
            </div>
        </div>

        <!-- Geo & Contact -->
        <div class="section-title">Geo & Contact</div>
        <div class="form-row">
            <div class="form-group">
                <label for="lat">Latitude</label>
                <input type="text" id="lat" name="lat"
                       value="<%= srs[9] != null ? srs[9] : "N/A" %>" readonly>
            </div>
            <div class="form-group">
                <label for="lng">Longitude</label>
                <input type="text" id="lng" name="lng"
                       value="<%= srs[10] != null ? srs[10] : "N/A" %>" readonly>
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="contact">Phone</label>
                <input type="text" id="contact" name="contact"
                       value="<%= srs[11] != null ? srs[11] : "N/A" %>" readonly>
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="text" id="email" name="email"
                       value="<%= srs[12] != null ? srs[12] : "N/A" %>" readonly>
            </div>
        </div>

        <!-- Admin & Staff -->
        <div class="section-title">Admin & Staff</div>
        <div class="form-row">
            <div class="form-group">
                <label for="adminUsername">Admin Username</label>
                <input type="text" id="adminUsername" name="adminUsername"
                       value="<%= srs[5] %>" readonly>
            </div>
            <div class="form-group">
                <label for="adminPassword">Password</label>
                <!-- Change type to "password" if you want it masked -->
                <input type="text" id="adminPassword" name="adminPassword"
                       value="<%= srs[14] != null ? srs[14] : "N/A" %>" readonly>
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="employees">No. of Employees</label>
                <input type="text" id="employees" name="employees"
                       value="<%= srs[13] != null ? srs[13] : "0" %>" readonly>
            </div>
            <div class="form-group">
                <label for="complaints">Total Complaints Linked</label>
                <input type="text" id="complaints" name="complaints"
                       value="<%= cnt != null ? cnt : 0 %>" readonly>
            </div>
        </div>

        <!-- Location -->
        <div class="section-title">Location</div>
        <div class="form-row">
            <div class="form-group-full">
                <label>Google Maps</label>
                <a class="maps-link" target="_blank"
                   href="https://www.google.com/maps?q=<%= srs[9] != null ? srs[9] : 0 %>,<%= srs[10] != null ? srs[10] : 0 %>">
                    View on Google Maps
                </a>
            </div>
        </div>

        <div class="form-actions">
            <button type="button" onclick="history.back()">Back</button>
        </div>
    </form>
</div>

</body>
</html>
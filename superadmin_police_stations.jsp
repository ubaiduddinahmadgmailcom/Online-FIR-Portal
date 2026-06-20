<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Police Stations</title>
<style>
  body {
    font-family: Arial, sans-serif;
    margin: 40px;
    background-color: #f5f5f5;
  }

  h2 {
    color: #333;
    text-align: center;
  }

  .btn {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 8px 14px;
    margin: 5px 0;
    border-radius: 5px;
    cursor: pointer;
    font-size: 14px;
    transition: background-color 0.3s;
    text-decoration: none;
  }

  .btn:hover {
    background-color: #0056b3;
  }

  .btn-danger {
    background-color: #dc3545;
  }

  .btn-danger:hover {
    background-color: #a71d2a;
  }

  table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
    background-color: white;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
  }

  th, td {
    padding: 12px 15px;
    text-align: left;
    border-bottom: 1px solid #ddd;
  }

  th {
    background-color: #007bff;
    color: white;
  }

  tr:hover {
    background-color: #f1f1f1;
  }

  form {
    display: inline;
  }
</style>
</head>
<body>

<% if (!"SUPER_ADMIN".equals(String.valueOf(session.getAttribute("role")))) { response.sendRedirect("../login.jsp"); return; } %>

<h2>Police Stations</h2>

<button class="btn" onclick="location.href='police-stations/add'">Add New Police Station</button>

<table>
  <tr>
    <th>ID</th>
    <th>Code</th>
    <th>Name</th>
    <th>City</th>
    <th>State</th>
    <th>Admin Username</th>
    <th>Actions</th>
  </tr>
  <%
    java.util.List<String[]> stations = (java.util.List<String[]>) request.getAttribute("stations");
    if (stations != null) {
      for (String[] r : stations) {
  %>
  <tr>
    <td><%= r[0] %></td>
    <td><%= r[1] == null ? "" : r[1] %></td>
    <td><%= r[2] %></td>
    <td><%= r[3] == null ? "" : r[3] %></td>
    <td><%= r[4] == null ? "" : r[4] %></td>
    <td><%= r[5] == null ? "" : r[5] %></td>
    <td>
      <a class="btn" href="police-stations/detail?stationId=<%= r[0] %>">View</a>
      <form method="post" action="police-stations" onsubmit="return confirm('Delete this police station? Complaints may lose association.');">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="station_id" value="<%= r[0] %>">
        <button type="submit" class="btn btn-danger">Delete</button>
      </form>
    </td>
  </tr>
  <% }} %>
</table>

<button class="btn" onclick="location.href='../superadmin_dashboard.jsp'">Back</button>

</body>
</html>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Police Station</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background-color: #f5f5f5;
    margin: 40px;
  }

  h2 {
    text-align: center;
    color: #333;
    margin-bottom: 30px;
  }

  form {
    background-color: #fff;
    padding: 30px;
    max-width: 600px;
    margin: 0 auto;
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
  }

  label {
    display: block;
    margin-top: 15px;
    font-weight: bold;
    color: #555;
  }

  input[type="text"],
  input[type="number"],
  input[type="email"],
  input[type="password"] {
    width: 100%;
    padding: 10px 12px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 6px;
    box-sizing: border-box;
    font-size: 14px;
  }

  input::placeholder {
    color: #aaa;
  }

  button {
    margin-top: 20px;
    padding: 10px 20px;
    font-size: 14px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    transition: background-color 0.3s;
  }

  button[type="submit"] {
    background-color: #28a745;
    color: white;
    margin-right: 10px;
  }

  button[type="submit"]:hover {
    background-color: #218838;
  }

  button[type="button"] {
    background-color: #dc3545;
    color: white;
  }

  button[type="button"]:hover {
    background-color: #a71d2a;
  }
</style>
</head>
<body>

<% if (!"SUPER_ADMIN".equals(String.valueOf(session.getAttribute("role")))) {
    response.sendRedirect("../login.jsp"); return;
} %>

<h2>Add New Police Station</h2>

<form method="post" action="add">
  <label>Station Unique Code:</label>
  <input type="text" name="station_code" required>

  <label>Name:</label>
  <input type="text" name="name" required>

  <label>Type:</label>
  <input type="text" name="type" placeholder="City HQ / Zone Office / etc">

  <label>Address:</label>
  <input type="text" name="address">

  <label>State:</label>
  <input type="text" name="state">

  <label>City:</label>
  <input type="text" name="city">

  <label>PIN:</label>
  <input type="text" name="pin">

  <label>Latitude:</label>
  <input type="text" name="lat" required>

  <label>Longitude:</label>
  <input type="text" name="lng" required>

  <label>Contact Phone:</label>
  <input type="text" name="contact">

  <label>Contact Email:</label>
  <input type="email" name="contact_email">

  <label>No. of Employees:</label>
  <input type="number" name="no_of_employees" min="0" value="0">

  <label>Admin Username (unique):</label>
  <input type="text" name="admin_username" required>

  <label>Admin Password:</label>
  <input type="password" name="admin_password" required>

  <button type="submit">Add</button>
  <button type="button" onclick="history.back()">Cancel</button>
</form>

</body>
</html>

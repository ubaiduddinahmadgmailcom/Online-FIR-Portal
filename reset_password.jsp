<!DOCTYPE html>
<html>
<head>
    <title>Reset Password</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .card {
            background: white;
            padding: 40px;
            width: 350px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            text-align: center;
        }

        .card h2 {
            margin-bottom: 25px;
            color: #333;
        }

        .input-box {
            width: 100%;
            padding: 10px;
            margin: 10px 0 20px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }

        .btn {
            width: 100%;
            padding: 10px;
            background: #667eea;
            border: none;
            color: white;
            font-size: 15px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover {
            background: #5a67d8;
        }

        .back-link {
            display: block;
            margin-top: 15px;
            text-decoration: none;
            color: #555;
            font-size: 14px;
        }

        .back-link:hover {
            color: #000;
        }

        .error {
            color: red;
            font-size: 13px;
            margin-bottom: 10px;
        }
    </style>

    <script>
        function validateForm() {
            var pass = document.getElementById("newPassword").value;
            var confirm = document.getElementById("confirmPassword").value;

            if (pass !== confirm) {
                alert("Passwords do not match!");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>

    <div class="card">
        <h2>Reset Password</h2>

        <form method="post" action="reset-password" onsubmit="return validateForm();">

            <input type="hidden" name="email" 
                   value="<%= request.getParameter("email") %>">

            <input type="password" 
                   id="newPassword"
                   name="newPassword" 
                   class="input-box"
                   placeholder="Enter New Password" required>

            <input type="password" 
                   id="confirmPassword"
                   name="confirmPassword" 
                   class="input-box"
                   placeholder="Confirm Password" required>

            <button type="submit" class="btn">Update Password</button>

        </form>

        <a href="login.jsp" class="back-link">? Back to Login</a>
    </div>

</body>
</html>

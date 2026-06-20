package com.fir.web;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "GoogleLoginServlet", urlPatterns = {"/GoogleLoginServlet"})
public class GoogleLoginServlet extends HttpServlet {

    // TODO: configure your DB connection here
    private Connection getConnection() throws SQLException {
        // Change to your real DB URL / user / password
        String url = "jdbc:mysql://localhost:3306/online_fir_db"; // example
        String user = "root";
        String pass = "9699397179";
        return DriverManager.getConnection(url, user, pass);
    }

    /**
     * Handles both GET and POST.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        handleGoogleLogin(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        handleGoogleLogin(request, response);
    }

    private void handleGoogleLogin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ============================
        // 1. GET EMAIL FROM GOOGLE
        // ============================
        // You must have already done the Google OAuth 2.0 flow at this point
        // (redirect to Google, get "code", exchange for access_token, call
        // https://www.googleapis.com/oauth2/v2/userinfo and read the "email").
        //
        // For demo purposes, I'm assuming you now have that email as a String.
        // Replace the line below with your own logic that gets the Google email.
        // Example:
        //   String googleEmail = googleUser.getEmail();
        //   String googleName  = googleUser.getName();
        // For now, I'm just reading from a request param to keep it simple:
        //   /GoogleLoginServlet?googleEmail=test@example.com
        // (Good for local testing, until OAuth is wired.)
        String googleEmail = request.getParameter("googleEmail");
        String googleName  = request.getParameter("googleName"); // optional

        if (googleEmail == null || googleEmail.trim().isEmpty()) {
            // If no email found, go back to login with an error
            response.sendRedirect("login.jsp?errorGoogle=1");
            return;
        }

        googleEmail = googleEmail.trim().toLowerCase();

        // ============================
        // 2. CHECK IF USER EXISTS
        // ============================
        // Change table / column names according to your schema.
        // Example table: users(id, email, full_name, ...)
        try (Connection con = getConnection()) {
            String sql = "SELECT id, full_name FROM users WHERE email = ?";
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setString(1, googleEmail);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        // ============================
                        // 3. EXISTING USER → LOGIN
                        // ============================
                        int userId = rs.getInt("id");
                        String fullName = rs.getString("full_name");

                        HttpSession session = request.getSession(true);
                        session.setAttribute("userId", userId);
                        session.setAttribute("userName", fullName); // used in your JSPs

                        // Redirect to user dashboard (adjust path as needed)
                        response.sendRedirect("userDashboard.jsp");
                    } else {
                        // ============================
                        // 4. NEW USER → GO TO REGISTER
                        // ============================
                        // You can auto‑register, or send them to registration
                        // with email pre‑filled.
                        String encodedEmail = URLEncoder.encode(googleEmail, StandardCharsets.UTF_8);
                        String encodedName  = googleName != null
                                ? URLEncoder.encode(googleName, StandardCharsets.UTF_8)
                                : "";
                        // Example: registration.jsp?googleEmail=..&googleName=..
                        response.sendRedirect("registration.jsp?googleEmail=" + encodedEmail
                                + "&googleName=" + encodedName);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            // On DB error, redirect back with a generic error
            response.sendRedirect("login.jsp?errorGoogleDb=1");
        }
    }

    @Override
    public String getServletInfo() {
        return "Handles 'Continue with Google' and logs in existing users from DB.";
    }
}
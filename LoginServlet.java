/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.fir.web;

import java.sql.*;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author AFSHAN
 */
@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    private Connection getConn() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/online_fir_db?useSSL=false&serverTimezone=UTC", "root", "9699397179");
    }

    /**
     * Processes requests for
     * 
     * both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet LoginServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet LoginServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param requset
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String identifier = request.getParameter("identifier");
        if (identifier == null || identifier.trim().isEmpty()) {
            identifier = request.getParameter("email"); // backward compat
        }
        String password = request.getParameter("password");

        if (identifier == null || password == null) {
            response.getWriter().println("Missing credentials");
            return;
        }

        try (Connection con = getConn()) {
            // 1) Super Admin
            try (PreparedStatement ps = con.prepareStatement(
                    "SELECT id, username FROM super_admins WHERE username=? AND password=?")) {
                ps.setString(1, identifier);
                ps.setString(2, password);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        HttpSession s = request.getSession(true);
                        s.setAttribute("role", "SUPER_ADMIN");
                        s.setAttribute("superAdminId", rs.getInt("id"));
                        s.setAttribute("adminUser", rs.getString("username"));
                        request.getRequestDispatcher("superadmin_dashboard.jsp")
       .forward(request, response);

                        return;
                    }
                }
            }

            // 2) Police Station Admin
            try (PreparedStatement ps = con.prepareStatement(
                    "SELECT station_id, name, admin_username FROM police_stations WHERE admin_username=? AND admin_password=?")) {
                ps.setString(1, identifier);
                ps.setString(2, password);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        HttpSession s = request.getSession(true);
                        s.setAttribute("role", "STATION_ADMIN");
                        s.setAttribute("stationId", rs.getInt("station_id"));
                        s.setAttribute("stationName", rs.getString("name"));
                        s.setAttribute("stationAdminUser", rs.getString("admin_username"));
                        request.getRequestDispatcher("station_admin_dashboard.jsp")
       .forward(request, response);

                        return;
                    }
                }
            }

            // 3) Regular User (email+password)
            try (PreparedStatement ps = con.prepareStatement(
                    "SELECT user_id, name FROM users WHERE email=? AND password=?")) {
                ps.setString(1, identifier);
                ps.setString(2, password);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        HttpSession s = request.getSession(true);
                        s.setAttribute("role", "USER");
                        s.setAttribute("userId", rs.getInt("user_id"));
                        s.setAttribute("userName", rs.getString("name"));
                      response.sendRedirect(request.getContextPath() + "/user_dashboard.jsp");


                        return;
                    }
                }
            }

            // If no match found
            response.sendRedirect("login.jsp?error=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=1");
        }
    }

    // Keep the existing doGet method if you have one, or add this:
    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}

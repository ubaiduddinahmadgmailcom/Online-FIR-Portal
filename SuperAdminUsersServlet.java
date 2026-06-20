/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.fir.web;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author AFSHAN
 */
@WebServlet(name = "SuperAdminUsersServlet", urlPatterns = {"/superadmin/users"})
public class SuperAdminUsersServlet extends HttpServlet {

    private Connection getConn() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/online_fir_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                "root", "9699397179");
    }

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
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
            out.println("<title>Servlet SuperAdminUsersServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet SuperAdminUsersServlet at " + request.getContextPath() + "</h1>");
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
        HttpSession s = request.getSession(false);
        if (s == null || !"SUPER_ADMIN".equals(s.getAttribute("role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        List<String[]> users = new ArrayList<>();
        try (Connection con = getConn()) {
            String distExpr = "(6371 * acos( cos(radians(IFNULL(u.reg_lat,0))) * cos(radians(IFNULL(ps.lat,0))) * "
                    + "cos(radians(IFNULL(ps.lng,0)) - radians(IFNULL(u.reg_lng,0))) + "
                    + "sin(radians(IFNULL(u.reg_lat,0))) * sin(radians(IFNULL(ps.lat,0))) ))";
            String sql
                    = "SELECT u.user_id, u.name, u.email, u.city, u.state, " + "  (SELECT station_id FROM police_stations ps ORDER BY " + distExpr + " LIMIT 1) AS nearest_station_id, "
                    + "  (SELECT name FROM police_stations ps ORDER BY " + distExpr + " LIMIT 1) AS nearest_station_name "
                    + "FROM users u ORDER BY u.user_id DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                users.add(new String[]{
                    String.valueOf(rs.getInt("user_id")),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("city"),
                    rs.getString("state"),
                    rs.getString("nearest_station_id"),
                    rs.getString("nearest_station_name")
                });
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }

        request.setAttribute("users", users);
        request.getRequestDispatcher("/superadmin_users.jsp").forward(request, response);

    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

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

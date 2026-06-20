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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 *
 * @author A
 * FSHAN
 */
@WebServlet(name = "AdminComplaintDetailServlet", urlPatterns = {"/admin/complaint"})
public class AdminComplaintDetailServlet extends HttpServlet {

    private Connection getConn() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/online_fir_db?useSSL=false&serverTimezone=UTC", "root", "9699397179");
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
            out.println("<title>Servlet AdminComplaintDetailServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminComplaintDetailServlet at " + request.getContextPath() + "</h1>");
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
        if (s == null || s.getAttribute("adminId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int cid = Integer.parseInt(request.getParameter("complaintId"));

        try (Connection con = getConn()) {

            // Fetch complaint details into a Map
            Map<String, String> complaint = new HashMap<>();
            try (PreparedStatement ps = con.prepareStatement(
                    "SELECT c.*, u.name AS uname, u.email, u.contact, p.name AS station_name "
                    + "FROM complaints c "
                    + "JOIN users u ON c.user_id=u.user_id "
                    + "LEFT JOIN police_stations p ON c.police_station_id=p.station_id "
                    + "WHERE c.complaint_id=?"
            )) {
                ps.setInt(1, cid);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        complaint.put("id", rs.getString("complaint_id"));
                        complaint.put("category", rs.getString("category"));
                        complaint.put("status", rs.getString("status"));
                        complaint.put("description", rs.getString("description"));
                        complaint.put("userName", rs.getString("uname"));
                        complaint.put("email", rs.getString("email"));
                        complaint.put("contact", rs.getString("contact"));
                        complaint.put("policeStation", rs.getString("station_name"));
                    } else {
                        response.getWriter().println("Not found");
                        return;
                    }
                }
            }

            // Fetch complaint images
            List<String> imgs = new ArrayList<>();
            try (PreparedStatement ps2 = con.prepareStatement(
                    "SELECT image_path FROM complaint_images WHERE complaint_id=?"
            )) {
                ps2.setInt(1, cid);
                try (ResultSet rs2 = ps2.executeQuery()) {
                    while (rs2.next()) {
                        imgs.add(rs2.getString(1));
                    }
                }
            }

            request.setAttribute("c", complaint); // pass Map to JSP
            request.setAttribute("images", imgs);

        } catch (Exception e) {
            throw new ServletException(e);
        }

        request.getRequestDispatcher("/admin_complaint_detail.jsp").forward(request, response);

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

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
@WebServlet(name = "ComplaintDetailServlet", urlPatterns = {"/ComplaintDetailServlet"})
public class ComplaintDetailServlet extends HttpServlet {

    private Connection getConn() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/online_fir_db?useSSL=false&serverTimezone=UTC", "root", "9699397179");
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ComplaintDetailServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ComplaintDetailServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession s = request.getSession(false);
        if (s == null || s.getAttribute("userId") == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        int userId = (Integer) s.getAttribute("userId");
        int id = Integer.parseInt(request.getParameter("complaintId"));

        try (Connection con = getConn()) {

            // Fetch complaint details
            PreparedStatement ps = con.prepareStatement(
                    "SELECT c.*, p.name AS station_name FROM complaints c "
                    + "LEFT JOIN police_stations p ON c.police_station_id=p.station_id "
                    + "WHERE c.complaint_id=? AND c.user_id=?"
            );
            ps.setInt(1, id);
            ps.setInt(2, userId);

            String status = null;
            String category = null;
            String stationName = null;
            String description = null;
            String translatedDescription = null;
            String translatedLang = null;
            String adminMessage = null;
            String userFaceImage = null;
            int complaintId = 0;

            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    response.getWriter().println("Not found");
                    return;
                }
                complaintId = rs.getInt("complaint_id");
                status = rs.getString("status");
                category = rs.getString("category");
                stationName = rs.getString("station_name");
                description = rs.getString("description");
                translatedDescription = rs.getString("translated_description");
                translatedLang = rs.getString("translated_lang");
                adminMessage = rs.getString("admin_message");
                userFaceImage = rs.getString("user_face_image");
            }

            // Fetch complaint images
            PreparedStatement ps2 = con.prepareStatement(
                    "SELECT image_path FROM complaint_images WHERE complaint_id=?"
            );
            ps2.setInt(1, id);
            java.util.List<String> images = new java.util.ArrayList<>();
            try (ResultSet rs2 = ps2.executeQuery()) {
                while (rs2.next()) {
                    images.add(rs2.getString(1));
                }
            }

            // Set all data as request attributes
            request.setAttribute("complaintId", complaintId);
            request.setAttribute("status", status);
            request.setAttribute("category", category);
            request.setAttribute("stationName", stationName);
            request.setAttribute("description", description);
            request.setAttribute("translatedDescription", translatedDescription);
            request.setAttribute("translatedLang", translatedLang);
            request.setAttribute("adminMessage", adminMessage);
            request.setAttribute("userFaceImage", userFaceImage);
            request.setAttribute("images", images);

        } catch (Exception e) {
            throw new ServletException(e);
        }

        request.getRequestDispatcher("/complaint_detail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

   
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}

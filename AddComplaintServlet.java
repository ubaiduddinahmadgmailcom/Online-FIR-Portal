/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.fir.web;

import java.util.*;
import java.sql.*;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.Collection;

/**
 *
 * @author AFSHAN
 */
@WebServlet(name = "AddComplaintServlet", urlPatterns = {"/AddComplaintServlet"})
@MultipartConfig(fileSizeThreshold = 10241024, maxFileSize = 510241024, maxRequestSize = 301024 * 1024)
public class AddComplaintServlet extends HttpServlet {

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
            out.println("<title>Servlet AddComplaintServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AddComplaintServlet at " + request.getContextPath() + "</h1>");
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
    // GET: compute nearest stations and forward to JSP
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession s = request.getSession(false);
        if (s == null || s.getAttribute("userId") == null) {
            response.sendRedirect("../login.jsp");
            return;
        }
        int userId = (Integer) s.getAttribute("userId");

        Double baseLat = null, baseLng = null;

        // Optional: if you pass live coords (?lat=..&lng=..), they override
        String latParam = request.getParameter("lat");
        String lngParam = request.getParameter("lng");
        if (latParam != null && lngParam != null && !latParam.isEmpty() && !lngParam.isEmpty()) {
            try {
                baseLat = Double.valueOf(latParam);
                baseLng = Double.valueOf(lngParam);
            } catch (NumberFormatException ignored) {
            }
        }

        try (Connection con = getConn()) {
            if (baseLat == null || baseLng == null) {
                PreparedStatement psUser = con.prepareStatement("SELECT reg_lat, reg_lng FROM users WHERE user_id=?");
                psUser.setInt(1, userId);
                ResultSet rsUser = psUser.executeQuery();
                if (rsUser.next()) {
                    baseLat = rsUser.getObject("reg_lat") != null ? rsUser.getDouble("reg_lat") : null;
                    baseLng = rsUser.getObject("reg_lng") != null ? rsUser.getDouble("reg_lng") : null;
                }
            }

            // Fallback: if still null, just list all stations by name
            List<String[]> stations = new ArrayList<>();
            if (baseLat != null && baseLng != null) {
                String sql
                        = "SELECT station_id, name, city, state, "
                        + "(6371 * acos( cos(radians(?)) * cos(radians(lat)) * cos(radians(lng) - radians(?)) + sin(radians(?)) * sin(radians(lat)) )) AS distance_km "
                        + "FROM police_stations "
                        + "ORDER BY distance_km ASC LIMIT 10";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setDouble(1, baseLat);
                ps.setDouble(2, baseLng);
                ps.setDouble(3, baseLat);
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    stations.add(new String[]{
                        String.valueOf(rs.getInt("station_id")),
                        rs.getString("name"),
                        rs.getString("city"),
                        rs.getString("state"),
                        String.format("%.2f", rs.getDouble("distance_km"))
                    });
                }

                // If no stations found, fallback to all (should not happen unless table empty)
                if (stations.isEmpty()) {
                    ResultSet rsAll = con.createStatement().executeQuery(
                            "SELECT station_id, name, city, state FROM police_stations ORDER BY name");
                    while (rsAll.next()) {
                        stations.add(new String[]{
                            String.valueOf(rsAll.getInt("station_id")),
                            rsAll.getString("name"),
                            rsAll.getString("city"),
                            rsAll.getString("state"),
                            null
                        });
                    }
                }
            } else {
                ResultSet rsAll = con.createStatement().executeQuery(
                        "SELECT station_id, name, city, state FROM police_stations ORDER BY name");
                while (rsAll.next()) {
                    stations.add(new String[]{
                        String.valueOf(rsAll.getInt("station_id")),
                        rsAll.getString("name"),
                        rsAll.getString("city"),
                        rsAll.getString("state"),
                        null
                    });
                }
            }

            request.setAttribute("stations", stations);
            request.setAttribute("baseLat", baseLat);
            request.setAttribute("baseLng", baseLng);
        } catch (Exception e) {
            throw new ServletException(e);
        }

        request.getRequestDispatcher("/add_complaint.jsp").forward(request, response);
    }

// POST: save complaint (your existing code)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession s = request.getSession(false);
        if (s == null || s.getAttribute("userId") == null) {
            response.sendRedirect("../login.jsp");
            return;
        }
        int userId = (Integer) s.getAttribute("userId");
        String category = request.getParameter("category");
        String desc = request.getParameter("description");
        String tLang = request.getParameter("translated_lang");
        String tDesc = request.getParameter("translated_description");
        String reportLat = request.getParameter("report_lat");
        String reportLng = request.getParameter("report_lng");
        int stationId = Integer.parseInt(request.getParameter("police_station_id"));

        Part facePart = request.getPart("face");
        Collection<Part> parts = request.getParts();

        String uploadRoot = "D:/NetbeansProject/OnlineFir/web/uploads";
        Files.createDirectories(Paths.get(uploadRoot, "faces"));
        Files.createDirectories(Paths.get(uploadRoot, "crime"));

        String facePathRel = null;
        if (facePart != null && facePart.getSize() > 0) {
            String fileName = System.currentTimeMillis() + "_" + Paths.get(facePart.getSubmittedFileName()).getFileName().toString();
            Path dest = Paths.get(uploadRoot, "faces", fileName);
            try (InputStream in = facePart.getInputStream()) {
                Files.copy(in, dest, StandardCopyOption.REPLACE_EXISTING);
            }
            facePathRel = "uploads/faces/" + fileName;
        }

        int complaintId = 0;

        try (Connection con = getConn()) {
            con.setAutoCommit(false);

            String sql = "INSERT INTO complaints(user_id, police_station_id, category, user_face_image, description, translated_lang, translated_description, report_lat, report_lng) VALUES (?,?,?,?,?,?,?,?,?)";
            try (PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, userId);
                ps.setInt(2, stationId);
                ps.setString(3, category);
                ps.setString(4, facePathRel);
                ps.setString(5, desc);
                ps.setString(6, (tLang == null || tLang.isEmpty()) ? null : tLang);
                ps.setString(7, (tDesc == null || tDesc.isEmpty()) ? null : tDesc);
                if (reportLat != null && !reportLat.isEmpty()) {
                    ps.setBigDecimal(8, new java.math.BigDecimal(reportLat));
                    ps.setBigDecimal(9, new java.math.BigDecimal(reportLng));
                } else {
                    ps.setNull(8, java.sql.Types.DECIMAL);
                    ps.setNull(9, java.sql.Types.DECIMAL);
                }
                ps.executeUpdate();
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    complaintId = rs.getInt(1);
                }
            }

            for (Part p : parts) {
                if ("crimeImages".equals(p.getName()) && p.getSize() > 0) {
                    String fname = System.currentTimeMillis() + "_" + Paths.get(p.getSubmittedFileName()).getFileName().toString();
                    Path dest = Paths.get(uploadRoot, "crime", fname);
                    try (InputStream in = p.getInputStream()) {
                        Files.copy(in, dest, StandardCopyOption.REPLACE_EXISTING);
                    }
                    String rel = "uploads/crime/" + fname;
                    try (PreparedStatement ps2 = con.prepareStatement("INSERT INTO complaint_images(complaint_id,image_path) VALUES (?,?)")) {
                        ps2.setInt(1, complaintId);
                        ps2.setString(2, rel);
                        ps2.executeUpdate();
                    }
                }
            }

            con.commit();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
            return;
        }

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<script>alert('Report submitted successfully'); window.location='user_dashboard.jsp';</script>");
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

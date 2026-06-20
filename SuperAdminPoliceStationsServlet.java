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
@WebServlet(name = "SuperAdminPoliceStationsServlet", urlPatterns = {"/superadmin/police-stations"})
public class SuperAdminPoliceStationsServlet extends HttpServlet {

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
            out.println("<title>Servlet SuperAdminPoliceStationsServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet SuperAdminPoliceStationsServlet at " + request.getContextPath() + "</h1>");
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

        List<String[]> stations = new ArrayList<>();
        try (Connection con = getConn(); PreparedStatement ps = con.prepareStatement(
                "SELECT station_id, station_code, name, city, state, admin_username FROM police_stations ORDER BY station_id DESC")) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                stations.add(new String[]{
                    String.valueOf(rs.getInt("station_id")),
                    rs.getString("station_code"),
                    rs.getString("name"),
                    rs.getString("city"),
                    rs.getString("state"),
                    rs.getString("admin_username")
                });
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }

        request.setAttribute("stations", stations);
        request.getRequestDispatcher("/superadmin_police_stations.jsp").forward(request, response);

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
        HttpSession s = request.getSession(false);
        if (s == null || !"SUPER_ADMIN".equals(s.getAttribute("role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int sid = Integer.parseInt(request.getParameter("station_id"));
            try (Connection con = getConn()) {
                PreparedStatement ps = con.prepareStatement("DELETE FROM police_stations WHERE station_id=?");
                ps.setInt(1, sid);
                ps.executeUpdate();
            } catch (SQLException ex) {
                // Likely FK issue if complaints reference this station
                request.setAttribute("error", "Could not delete station. It may have linked complaints.");
            } catch (Exception e) {
                throw new ServletException(e);
            }
            response.sendRedirect("police-stations");
        } else {
            response.sendRedirect("police-stations");
        }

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

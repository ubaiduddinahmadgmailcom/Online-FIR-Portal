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

/**
 *
 * @author AFSHAN
 */
@WebServlet(name = "SuperAdminAddStationServlet", urlPatterns = {"/superadmin/police-stations/add"})
public class SuperAdminAddStationServlet extends HttpServlet {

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
            out.println("<title>Servlet SuperAdminAddStationServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet SuperAdminAddStationServlet at " + request.getContextPath() + "</h1>");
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
            response.sendRedirect("../../login.jsp");
            return;
        }
        request.getRequestDispatcher("/superadmin_add_station.jsp").forward(request, response);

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
            response.sendRedirect("../../login.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");
        String code = request.getParameter("station_code");
        String name = request.getParameter("name");
        String type = request.getParameter("type");
        String address = request.getParameter("address");
        String state = request.getParameter("state");
        String city = request.getParameter("city");
        String pin = request.getParameter("pin");
        String lat = request.getParameter("lat");
        String lng = request.getParameter("lng");
        String phone = request.getParameter("contact");
        String email = request.getParameter("contact_email");
        String empCount = request.getParameter("no_of_employees");
        String adminUser = request.getParameter("admin_username");
        String adminPass = request.getParameter("admin_password");

        if (code == null || name == null || lat == null || lng == null || adminUser == null || adminPass == null) {
            response.getWriter().println("Missing required fields.");
            return;
        }
        try (Connection con = getConn()) {
            String sql = "INSERT INTO police_stations(station_code,name,type,address,state,city,pin,lat,lng,contact,contact_email,no_of_employees,admin_username,admin_password) "
                    + "VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setString(1, code);
                ps.setString(2, name);
                ps.setString(3, type);
                ps.setString(4, address);
                ps.setString(5, state);
                ps.setString(6, city);
                ps.setString(7, pin);
                ps.setBigDecimal(8, new java.math.BigDecimal(lat));
                ps.setBigDecimal(9, new java.math.BigDecimal(lng));
                ps.setString(10, phone);
                ps.setString(11, email);
                ps.setInt(12, (empCount == null || empCount.isEmpty()) ? 0 : Integer.parseInt(empCount));
                ps.setString(13, adminUser);
                ps.setString(14, adminPass);
                ps.executeUpdate();
            }
        } catch (SQLException ex) {
            response.getWriter().println("Error: " + ex.getMessage());
            return;
        } catch (Exception e) {
            throw new ServletException(e);
        }
        response.sendRedirect("../police-stations");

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

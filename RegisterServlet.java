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

/**
 *
 * @author AFSHAN
 */
@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    private Connection getConn() throws SQLException {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL Driver not found.", e);
        }

        return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/online_fir_db?useSSL=false&serverTimezone=UTC",
                "root",
                "9699397179"
        );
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
            out.println("<title>Servlet RegisterServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet RegisterServlet at " + request.getContextPath() + "</h1>");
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
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String state = request.getParameter("state");
        String city = request.getParameter("city");
        String pin = request.getParameter("pin");
        String password = request.getParameter("password");
        String cpassword = request.getParameter("cpassword");
        String lat = request.getParameter("reg_lat");
        String lng = request.getParameter("reg_lng");
        if (name == null || email == null || !password.equals(cpassword) || lat == null || lng == null || lat.isEmpty()) {
            response.getWriter().println("Invalid data or location not allowed.");
            return;
        }
        try (Connection con = getConn()) {

            String sql = "INSERT INTO users(name,email,contact,state,city,pin,password,reg_lat,reg_lng) VALUES(?,?,?,?,?,?,?,?,?)";

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, contact);
                ps.setString(4, state);
                ps.setString(5, city);
                ps.setString(6, pin);
                ps.setString(7, password);
                ps.setBigDecimal(8, new java.math.BigDecimal(lat));
                ps.setBigDecimal(9, new java.math.BigDecimal(lng));

                ps.executeUpdate();
            }

            // SUCCESS
            response.sendRedirect(request.getContextPath() + "/login.jsp?registered=1");

        } catch (java.sql.SQLIntegrityConstraintViolationException e) {

            // Duplicate email
            response.sendRedirect(request.getContextPath() + "/registration.jsp?error=exists");

        } catch (java.sql.SQLException e) {

            e.printStackTrace();
            response.sendRedirect("registration.jsp?error=db");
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

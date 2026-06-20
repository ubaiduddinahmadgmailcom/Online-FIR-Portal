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
@WebServlet(name = "StationAdminComplaintActionServlet", urlPatterns = {"/station/complaint/action"})
public class StationAdminComplaintActionServlet extends HttpServlet {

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
            out.println("<title>Servlet StationAdminComplaintActionServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet StationAdminComplaintActionServlet at " + request.getContextPath() + "</h1>");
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
        HttpSession s = request.getSession(false);
        if (s == null || !"STATION_ADMIN".equals(s.getAttribute("role"))) {
            response.sendRedirect("../../login.jsp");
            return;
        }
        int stationId = (Integer) s.getAttribute("stationId");
        int cid = Integer.parseInt(request.getParameter("complaint_id"));
        String action = request.getParameter("action");
        String msg = request.getParameter("admin_message");

        try (Connection con = getConn()) {
            if ("delete".equals(action)) {
                PreparedStatement ps = con.prepareStatement("DELETE FROM complaints WHERE complaint_id=? AND police_station_id=?");
                ps.setInt(1, cid);
                ps.setInt(2, stationId);
                ps.executeUpdate();
                response.sendRedirect("../complaints");
                return;
            } else if ("accept".equals(action)) {
                PreparedStatement ps = con.prepareStatement(
                        "UPDATE complaints SET status='Accepted', admin_message=? WHERE complaint_id=? AND police_station_id=?");
                ps.setString(1, msg);
                ps.setInt(2, cid);
                ps.setInt(3, stationId);
                ps.executeUpdate();
            } else if ("reject".equals(action)) {
                PreparedStatement ps = con.prepareStatement(
                        "UPDATE complaints SET status='Rejected', admin_message=? WHERE complaint_id=? AND police_station_id=?");
                ps.setString(1, msg);
                ps.setInt(2, cid);
                ps.setInt(3, stationId);
                ps.executeUpdate();
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }

        response.sendRedirect("../complaint?complaintId=" + cid);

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

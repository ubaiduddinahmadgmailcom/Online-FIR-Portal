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
@WebServlet(name = "SuperAdminStationDetailServlet", urlPatterns = {"/superadmin/police-stations/detail"})
public class SuperAdminStationDetailServlet extends HttpServlet {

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
            out.println("<title>Servlet SuperAdminStationDetailServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet SuperAdminStationDetailServlet at " + request.getContextPath() + "</h1>");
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

    int sid = Integer.parseInt(request.getParameter("stationId"));

    try (Connection con = getConn()) {

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM police_stations WHERE station_id=?"
        );
        ps.setInt(1, sid);
        ResultSet rs = ps.executeQuery();

        if (!rs.next()) {
            response.getWriter().println("Police station not found");
            return;
        }

        // Expanded array to hold all fields
        String[] station = new String[15];
        station[0] = rs.getString("station_id");
        station[1] = rs.getString("station_code");
        station[2] = rs.getString("name");
        station[3] = rs.getString("city");
        station[4] = rs.getString("state");
        station[5] = rs.getString("admin_username");
        station[6] = rs.getString("type");
        station[7] = rs.getString("address");
        station[8] = rs.getString("pin");
        station[9] = rs.getString("lat");
        station[10] = rs.getString("lng");
        station[11] = rs.getString("contact");
        station[12] = rs.getString("contact_email");
        station[13] = rs.getString("no_of_employees");
        station[14] =rs.getString("Admin_Password");

        request.setAttribute("station", station);

        PreparedStatement ps2 = con.prepareStatement(
            "SELECT COUNT(*) FROM complaints WHERE police_station_id=?"
        );
        ps2.setInt(1, sid);
        ResultSet rs2 = ps2.executeQuery();
        rs2.next();
        int complaintCount = rs2.getInt(1);
        request.setAttribute("complaintCount", complaintCount);

    } catch (Exception e) {
        throw new ServletException(e);
    }

    request.getRequestDispatcher("/superadmin_station_detail.jsp").forward(request, response);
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

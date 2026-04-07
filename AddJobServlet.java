package com.profound;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/AddJobServlet")
public class AddJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String desc = request.getParameter("description");
        String company = request.getParameter("company");
        String location = request.getParameter("location");
        String salary = request.getParameter("salary");

        if(title == null || desc == null || company == null ||
           location == null || salary == null ||
           title.isEmpty() || desc.isEmpty() || company.isEmpty() ||
           location.isEmpty() || salary.isEmpty()) {

            response.sendRedirect("admin.jsp?msg=All fields required");
            return;
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
             "INSERT INTO jobs(title,description,company,location,salary) VALUES(?,?,?,?,?)")) {

            ps.setString(1, title);
            ps.setString(2, desc);
            ps.setString(3, company);
            ps.setString(4, location);
            ps.setString(5, salary);

            ps.executeUpdate();

            response.sendRedirect("admin.jsp?msg=Job Added");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin.jsp?msg=Error");
        }
    }
}
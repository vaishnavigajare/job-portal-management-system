package com.profound;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if(name == null || name.trim().isEmpty() ||
           email == null || email.trim().isEmpty() ||
           password == null || password.trim().isEmpty()) {

            response.sendRedirect("register.jsp?msg=All fields required");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {

            PreparedStatement check = con.prepareStatement("SELECT id FROM users WHERE email=?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();

            if(rs.next()){
                response.sendRedirect("register.jsp?msg=Email already exists");
                return;
            }

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(name,email,password) VALUES(?,?,?)");

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            ps.executeUpdate();

            response.sendRedirect("login.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?msg=Error");
        }
    }
}
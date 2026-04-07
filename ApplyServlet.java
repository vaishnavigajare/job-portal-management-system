package com.profound;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.io.InputStream;
import java.sql.*;

@WebServlet("/ApplyServlet")
@MultipartConfig
public class ApplyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if(userId == null){
            session.setAttribute("error","Login first");
            response.sendRedirect("login.jsp");
            return;
        }

        int jobId = Integer.parseInt(request.getParameter("jobId"));

        Part filePart = request.getPart("resume");

        if(filePart == null || filePart.getSize()==0){
            session.setAttribute("error","Upload PDF");
            response.sendRedirect("jobs.jsp");
            return;
        }

        String fileName = filePart.getSubmittedFileName();

        if(!fileName.endsWith(".pdf")){
            session.setAttribute("error","Only PDF allowed");
            response.sendRedirect("jobs.jsp");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {

            PreparedStatement check = con.prepareStatement(
                "SELECT id FROM applications WHERE user_id=? AND job_id=?");
            check.setInt(1,userId);
            check.setInt(2,jobId);

            ResultSet rs = check.executeQuery();

            if(rs.next()){
                session.setAttribute("error","Already applied");
                response.sendRedirect("jobs.jsp");
                return;
            }

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO applications(user_id,job_id,resume) VALUES(?,?,?)");

            ps.setInt(1,userId);
            ps.setInt(2,jobId);
            ps.setBlob(3,filePart.getInputStream());

            ps.executeUpdate();

            session.setAttribute("msg","Applied Successfully");
            response.sendRedirect("jobs.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error","Failed");
            response.sendRedirect("jobs.jsp");
        }
    }
}
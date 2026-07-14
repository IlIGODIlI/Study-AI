package com.studyplanner;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet handling submission of today's study hours.
 */
@WebServlet("/studySession")
public class StudySessionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int hours = Integer.parseInt(request.getParameter("hours"));
        
        try (Connection conn = DBconnection.getConnection()) {
            // Note: DB schema must have 'hours' column. Updating the entry for the current date.
            String query = "UPDATE study_sessions SET hours=? WHERE study_date=CURDATE()";
            try (PreparedStatement ps = conn.prepareStatement(query)) {
                ps.setInt(1, hours);
                ps.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        response.sendRedirect("subjects");
    }
}

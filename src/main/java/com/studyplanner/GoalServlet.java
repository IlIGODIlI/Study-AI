package com.studyplanner;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;

/**
 * Servlet handling request for AI Score Prediction.
 */
@WebServlet("/goal")
public class GoalServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int targetScore = Integer.parseInt(request.getParameter("targetScore"));
        int studyHours = Integer.parseInt(request.getParameter("studyHours"));
        
        // Simple linear calculation matching compiled bytecode logic: 50.0 + (studyHours * 5.0)
        double predicted = 50.0 + (studyHours * 5.0);
        
        request.setAttribute("target", targetScore);
        request.setAttribute("predicted", predicted);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("goalResult.jsp");
        dispatcher.forward(request, response);
    }
}

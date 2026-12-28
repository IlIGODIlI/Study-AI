package com.studyplanner;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

/** Shows the rough score projection. */
@WebServlet("/goal")
public class GoalServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            double target = Web.number(request, "targetScore", 0, 100);
            double hours = Web.number(request, "studyHours", 0, 24);
            double current = Planner.averageReadiness(StudyStore.subjects());
            request.setAttribute("target", target);
            request.setAttribute("current", current);
            request.setAttribute("projected", Planner.projectedScore(current, hours));
        } catch (Web.BadInput e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());
            return;
        } catch (SQLException e) {
            throw new ServletException("Could not load your subjects", e);
        }
        request.getRequestDispatcher("/WEB-INF/goalResult.jsp").forward(request, response);
    }
}

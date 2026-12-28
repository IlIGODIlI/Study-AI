package com.studyplanner;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;

/** The dashboard (GET) and adding a subject (POST). */
@WebServlet("/subjects")
public class SubjectServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            String name = request.getParameter("subject");
            if (name == null || name.isBlank() || name.length() > 100) {
                throw new Web.BadInput("Subject name must have 1 to 100 characters");
            }
            StudyStore.addSubject(new Subject(name.trim(),
                    (int) Web.number(request, "difficulty", 1, 5),
                    (int) Web.number(request, "mastery_score", 0, 100),
                    Web.number(request, "accuracy", 0, 100),
                    LocalDate.parse(String.valueOf(request.getParameter("examDate"))).toString()));
            response.sendRedirect("subjects"); // so refreshing the page doesn't add it twice
        } catch (Web.BadInput e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());
        } catch (DateTimeParseException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Choose an exam date");
        } catch (SQLException e) {
            throw new ServletException("Could not save the subject", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        LocalDate today = LocalDate.now();
        try {
            List<Subject> subjects = StudyStore.subjects();
            request.setAttribute("subjects", subjects);
            request.setAttribute("strongest", Planner.strongest(subjects).orElse(null));
            request.setAttribute("studyNext", Planner.studyNext(subjects, today).orElse(null));
            request.setAttribute("readiness", Planner.averageReadiness(subjects));
            request.setAttribute("recommendation", Planner.recommendation(subjects, today));
            request.setAttribute("activity", Planner.heatmap(
                    StudyStore.hoursSince(today.minusDays(Planner.HEATMAP_DAYS)), today));
        } catch (SQLException e) {
            throw new ServletException("Could not load the dashboard", e);
        }
        request.getRequestDispatcher("/WEB-INF/result.jsp").forward(request, response);
    }
}

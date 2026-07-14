package com.studyplanner;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Main servlet governing subject additions, analytics dashboard computations,
 * performance metrics (efficiency), weakest subjects identification, and study activity logs.
 */
@WebServlet("/subjects")
public class SubjectServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        System.out.println("doPost called");
        
        String name = request.getParameter("subject");
        int difficulty = Integer.parseInt(request.getParameter("difficulty"));
        String examDateStr = request.getParameter("examDate");
        
        if (examDateStr == null || examDateStr.isEmpty()) {
            examDateStr = "2026-01-01";
        }
        
        int masteryScore = Integer.parseInt(request.getParameter("mastery_score"));
        double accuracy = Double.parseDouble(request.getParameter("accuracy"));

        try (Connection conn = DBconnection.getConnection()) {
            String query = "INSERT INTO subjects(name, difficulty, mastery_score, accuracy, exam_date) VALUES (?, ?, ?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(query)) {
                ps.setString(1, name);
                ps.setInt(2, difficulty);
                ps.setInt(3, masteryScore);
                ps.setDouble(4, accuracy);
                ps.setDate(5, Date.valueOf(examDateStr));
                ps.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        doGet(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Subject> subjects = new ArrayList<>();
        
        try (Connection conn = DBconnection.getConnection()) {
            String query = "SELECT * FROM subjects";
            try (PreparedStatement ps = conn.prepareStatement(query);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Subject sub = new Subject(
                        rs.getString("name"),
                        rs.getInt("difficulty"),
                        rs.getInt("mastery_score"),
                        rs.getDouble("accuracy"),
                        rs.getString("exam_date")
                    );
                    subjects.add(sub);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Calculate scores to find the "best/top" performing subject based on bytecode logic
        Map<Subject, Integer> map = new HashMap<>();
        for (Subject sub : subjects) {
            int score = (sub.getDifficulty() * 2) + (100 - sub.getMasteryScore()) + (int)(100.0 - sub.getAccuracy());
            map.put(sub, score);
        }

        Subject topSubject = null;
        int maxScore = -1;
        for (Map.Entry<Subject, Integer> entry : map.entrySet()) {
            if (entry.getValue() > maxScore) {
                maxScore = entry.getValue();
                topSubject = entry.getKey();
            }
        }
        request.setAttribute("topSubject", topSubject);

        // Calculate overall efficiency: average of weighted scores (accuracy * 0.7 + mastery * 0.3)
        double totalWeightedScore = 0;
        for (Subject sub : subjects) {
            double weighted = (sub.getAccuracy() * 0.7) + (sub.getMasteryScore() * 0.3);
            totalWeightedScore += weighted;
        }

        double efficiency = 0;
        if (!subjects.isEmpty()) {
            efficiency = totalWeightedScore / subjects.size();
        }
        request.setAttribute("efficiency", efficiency);

        // Find the weakest subject: subject with the lowest accuracy
        Subject weakSubject = null;
        double minAccuracy = 100.0;
        for (Subject sub : subjects) {
            if (sub.getAccuracy() < minAccuracy) {
                minAccuracy = sub.getAccuracy();
                weakSubject = sub;
            }
        }
        request.setAttribute("weakSubject", weakSubject);

        // Generate recommendations
        String recommendation = "You're doing great! Keep studying consistently.";
        if (weakSubject != null) {
            if (weakSubject.getAccuracy() < 50.0) {
                recommendation = "Focus more on " + weakSubject.getName() + ". Your accuracy is only " + weakSubject.getAccuracy() + "%. Study at least 2 extra hours this week.";
            } else if (weakSubject.getAccuracy() < 70.0) {
                recommendation = "You should practice more questions in " + weakSubject.getName() + " to improve accuracy.";
            } else {
                recommendation = "Good progress! Continue revising " + weakSubject.getName() + ".";
            }
        }
        request.setAttribute("recommendation", recommendation);

        // Retrieve study session activity level for the consistency heatmap
        List<Integer> activity = new ArrayList<>();
        try (Connection conn = DBconnection.getConnection()) {
            String query = "SELECT hours FROM study_sessions ORDER BY study_date DESC LIMIT 30";
            try (PreparedStatement ps = conn.prepareStatement(query);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int hours = rs.getInt("hours");
                    if (hours >= 3) {
                        activity.add(2);
                    } else if (hours >= 1) {
                        activity.add(1);
                    } else {
                        activity.add(0);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.setAttribute("activity", activity);
        request.setAttribute("subjects", subjects);

        RequestDispatcher dispatcher = request.getRequestDispatcher("result.jsp");
        dispatcher.forward(request, response);
    }
}

package com.studyplanner;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** All database access. */
public final class StudyStore {

    private StudyStore() {
    }

    public static void addSubject(Subject subject) throws SQLException {
        String sql = "INSERT INTO subjects(name, difficulty, mastery_score, accuracy, exam_date) VALUES (?, ?, ?, ?, ?)";
        try (Connection connection = DBconnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, subject.getName());
            statement.setInt(2, subject.getDifficulty());
            statement.setInt(3, subject.getMasteryScore());
            statement.setDouble(4, subject.getAccuracy());
            statement.setDate(5, Date.valueOf(subject.getExamDate()));
            statement.executeUpdate();
        }
    }

    public static List<Subject> subjects() throws SQLException {
        List<Subject> subjects = new ArrayList<>();
        try (Connection connection = DBconnection.getConnection();
             PreparedStatement statement = connection.prepareStatement("SELECT * FROM subjects ORDER BY name");
             ResultSet rows = statement.executeQuery()) {
            while (rows.next()) {
                subjects.add(new Subject(rows.getString("name"), rows.getInt("difficulty"),
                        rows.getInt("mastery_score"), rows.getDouble("accuracy"), rows.getString("exam_date")));
            }
        }
        return subjects;
    }

    /** An UPDATE alone did nothing on days without a row, so sessions were lost silently. */
    public static void saveSession(LocalDate day, double hours) throws SQLException {
        String sql = "INSERT INTO study_sessions(study_date, hours) VALUES (?, ?) "
                + "ON DUPLICATE KEY UPDATE hours = VALUES(hours)";
        try (Connection connection = DBconnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setDate(1, Date.valueOf(day));
            statement.setDouble(2, hours);
            statement.executeUpdate();
        }
    }

    public static Map<LocalDate, Double> hoursSince(LocalDate start) throws SQLException {
        Map<LocalDate, Double> hours = new HashMap<>();
        try (Connection connection = DBconnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     "SELECT study_date, hours FROM study_sessions WHERE study_date >= ?")) {
            statement.setDate(1, Date.valueOf(start));
            try (ResultSet rows = statement.executeQuery()) {
                while (rows.next()) {
                    hours.put(rows.getDate("study_date").toLocalDate(), rows.getDouble("hours"));
                }
            }
        }
        return hours;
    }
}

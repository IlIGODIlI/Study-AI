package com.studyplanner;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/** Opens connections using DB_URL, DB_USER and DB_PASSWORD. */
public final class DBconnection {

    private DBconnection() {
    }

    public static Connection getConnection() throws SQLException {
        String password = System.getenv("DB_PASSWORD");
        if (password == null) {
            throw new SQLException("Set the DB_PASSWORD environment variable");
        }
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("The MySQL driver is missing", e);
        }
        return DriverManager.getConnection(
                setting("DB_URL", "jdbc:mysql://localhost:3306/ai_study_planner"), setting("DB_USER", "root"), password);
    }

    private static String setting(String name, String fallback) {
        String value = System.getenv(name);
        return value == null || value.isBlank() ? fallback : value;
    }
}

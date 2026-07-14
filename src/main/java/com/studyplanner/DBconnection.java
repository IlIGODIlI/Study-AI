package com.studyplanner;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 * Handles database connectivity with the MySQL database.
 * Supports environment variable overrides for URL, username, and password
 * to improve developer experience and security.
 */
public class DBconnection {

    public static Connection getConnection() throws Exception {
        // Allow database details to be overridden by environment variables for cloud/production readiness
        String url = System.getenv("DB_URL");
        if (url == null || url.trim().isEmpty()) {
            url = "jdbc:mysql://localhost:3306/ai_study_planner";
        }
        
        String user = System.getenv("DB_USER");
        if (user == null) {
            user = "root";
        }
        
        String password = System.getenv("DB_PASSWORD");
        if (password == null) {
            password = "231912";
        }

        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(url, user, password);
    }
}

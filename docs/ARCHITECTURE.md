# System Architecture Documentation

This document describes the architectural layout, class design, data models, and request-response cycles of the **Study-AI (Edu Pilot)** web application.

---

## 1. Architectural Pattern (MVC)

The application is structured around a classic **Model-View-Controller (MVC)** pattern:

*   **Model**: [Subject.java](file:///C:/Users/aryan/Study-AI/src/main/java/com/studyplanner/Subject.java) serves as the domain object, encapsulating properties representing a course.
*   **Controller**: Servlets handle HTTP request routing, database operations, and data binding.
    *   [SubjectServlet.java](file:///C:/Users/aryan/Study-AI/src/main/java/com/studyplanner/SubjectServlet.java) (Governs dashboard calculations and subject creation)
    *   [GoalServlet.java](file:///C:/Users/aryan/Study-AI/src/main/java/com/studyplanner/GoalServlet.java) (Handles performance projection metrics)
    *   [StudySessionServlet.java](file:///C:/Users/aryan/Study-AI/src/main/java/com/studyplanner/StudySessionServlet.java) (Handles daily study hours logging)
*   **View**: JSP files located in `src/main/webapp/` render responses dynamically by accessing attributes bound in servlet request contexts.

---

## 2. Request-Response Lifecycle Flow

Below is the request-response workflow from the user's browser, through the servlet controller layer, interacting with MySQL, and rendering JSP views:

```mermaid
sequenceDiagram
    autonumber
    actor User as B.Tech Student
    participant Browser as Web Browser
    participant Servlet as Servlet Controller
    participant DB as MySQL Database
    participant JSP as JSP View Engine

    User->>Browser: Enters study hours or views Dashboard
    Browser->>Servlet: Sends HTTP GET/POST Request (e.g. /subjects)
    activate Servlet
    Servlet->>DB: Query / Update database tables
    activate DB
    DB-->>Servlet: Returns ResultSet / Updates Rows
    deactivate DB
    Servlet->>Servlet: Performs analysis computations (Weighted Score / Efficiency)
    Servlet->>Browser: Binds computed values to request contexts
    Servlet->>JSP: Dispatches request to target page (e.g. result.jsp)
    activate JSP
    JSP->>JSP: Renders dynamic HTML & charts
    JSP-->>Browser: Sends fully-rendered HTML response
    deactivate JSP
    deactivate Servlet
    Browser-->>User: Displays Cyber-Slate Dark UI
```

---

## 3. Database Schema Layout

The relational schema consists of two tables:

### Subjects Table (`subjects`)
Tracks student performance parameters per individual course.

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for the subject |
| `name` | VARCHAR(100) | NOT NULL | Name of the course |
| `difficulty` | INT | DEFAULT 3 (Range: 1-5) | Perceived academic difficulty rating |
| `mastery_score` | INT | DEFAULT 0 (Range: 0-100) | Mastery evaluation score percentage |
| `accuracy` | DECIMAL(5,2) | DEFAULT 0.00 (Range: 0-100) | Accuracy score on quizzes/exams |
| `exam_date` | DATE | NOT NULL | Target date of the examination |

### Study Sessions Table (`study_sessions`)
Keeps daily logs of study hours to generate the Consistency Heatmap grid (tracks up to 30 days).

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | INT | PRIMARY KEY, AUTO_INCREMENT | Unique session identifier |
| `study_date` | DATE | UNIQUE, DEFAULT (CURRENT_DATE) | Log date (one session record per day) |
| `hours` | DECIMAL(4,2) | NOT NULL | Decimal value representing daily hours logged |

---

## 4. Class Diagram & Module Boundaries

The core Java packages are designed as modular layers:

```mermaid
classDiagram
    direction TB
    class DBconnection {
        +getConnection() Connection
    }
    class Subject {
        -name: String
        -difficulty: int
        -masteryScore: int
        -accuracy: double
        -examDate: String
        +getName() String
        +getDifficulty() int
        +getMasteryScore() int
        +getAccuracy() double
        +getExamDate() String
    }
    class SubjectServlet {
        +doPost(request, response) void
        +doGet(request, response) void
    }
    class GoalServlet {
        +doPost(request, response) void
    }
    class StudySessionServlet {
        +doPost(request, response) void
    }

    SubjectServlet ..> DBconnection : Uses Connection
    SubjectServlet ..> Subject : Maps SQL to instances
    StudySessionServlet ..> DBconnection : Uses Connection
    GoalServlet ..> DBconnection : Independent Calculations
```

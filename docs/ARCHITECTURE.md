# Architecture

Java servlets, JSP pages and MySQL. There is no framework.

| File | Job |
|---|---|
| `SubjectServlet` | Adds subjects and builds the dashboard |
| `StudySessionServlet` | Saves the hours for a day |
| `GoalServlet` | Works out the projected score |
| `Planner` | All the formulas. No servlet or database code, so it can be unit tested |
| `StudyStore` | All the SQL |
| `DBconnection` | Opens a connection from `DB_URL`, `DB_USER` and `DB_PASSWORD` |
| `Web` | Checks form numbers and escapes text for HTML and JavaScript |
| `Subject` | One subject |

```mermaid
sequenceDiagram
    Browser->>Servlet: GET or POST
    Servlet->>Web: check the form values
    Servlet->>StudyStore: read or save
    StudyStore->>MySQL: SQL with parameters
    Servlet->>Planner: work out readiness and urgency
    Servlet->>JSP: forward the results
    JSP-->>Browser: HTML with escaped text
```

The result pages are inside `WEB-INF`, so they can only be reached through a servlet that has prepared their data.

The tables are defined in [config/schema.sql](../config/schema.sql). `study_sessions.study_date` is unique, which lets saving a session be a single insert-or-update.

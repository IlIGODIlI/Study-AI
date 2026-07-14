# Frequently Asked Questions (FAQ) & Troubleshooting

This document addresses common queries, configuration issues, and troubleshooting steps for the **Study-AI (Edu Pilot)** web application.

---

### Q1: I get a `java.sql.SQLException: Access denied for user 'root'@'localhost'` error. How do I fix this?
**A**: This indicates that the database password in the code does not match your MySQL local password. 
*   **Fix**: Set the `DB_PASSWORD` environment variable to your actual MySQL password before booting Tomcat.
    *   *Windows*: `$env:DB_PASSWORD="yourpassword"`
    *   *Linux/macOS*: `export DB_PASSWORD="yourpassword"`
*   Alternatively, modify [DBconnection.java](file:///C:/Users/aryan/Study-AI/src/main/java/com/studyplanner/DBconnection.java) directly and adjust the fallback password on line 25 to match your local setup.

---

### Q2: Why is the Daily Study Sessions Heatmap completely blank?
**A**: The heatmap is populated by querying the database for records in the `study_sessions` table for the last 30 days. If the table is empty or has no records, the heatmap squares will default to gray.
*   **Fix**: Run the seed statement in `config/schema.sql` to initialize today's seed row, or make sure you enter a value inside the **Record Study Session** input on the home page and click **Save**. This updates today's records.

---

### Q3: When submitting hours, the page throws a SQL exception: `Unknown column 'hours_spent' in 'field list'`.
**A**: The legacy version of this project used the column name `hours_spent` in some places but queried `hours` in the Java codebase.
*   **Fix**: Make sure you have initialized the database using the updated `config/schema.sql`. The `study_sessions` table must contain the column named `hours` (decimal) for the servlets to execute successfully.

---

### Q4: I am deploying on an older Tomcat 9 server, and it throws `ClassNotFoundException` or `NoClassDefFoundError` for Servlet classes.
**A**: Tomcat 9 and older versions utilize the legacy `javax.servlet` package namespaces. Tomcat 10+ and Jakarta EE 9/10/11 utilize the modern `jakarta.servlet` namespaces.
*   **Solution**: We recommend deploying on **Tomcat 10.x** or newer. If you must use Tomcat 9, you will need to search and replace all imports of `jakarta.servlet` with `javax.servlet` across the recovered Java files and adjust dependencies in `pom.xml`.

---

### Q5: Can I run this without installing Apache Maven?
**A**: Yes. We have preserved the pre-compiled class files under `src/main/webapp/WEB-INF/classes` and the driver JARs in `src/main/webapp/WEB-INF/lib`. You can directly bundle the `src/main/webapp/` directory into a ZIP file, rename it to `ROOT.war`, and deploy it to your server container.

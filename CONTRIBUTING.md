# Contributing to Study-AI

Thank you for your interest in contributing to **Study-AI (Edu Pilot)**! We welcome contributions from developers of all skill levels to help improve this academic dashboard.

---

## Code of Conduct

By participating in this project, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md). Please report any unacceptable behavior to the project maintainers.

---

## How Can I Contribute?

### 1. Reporting Bugs
*   Check the [FAQ](docs/FAQ.md) first to ensure it is not a known configuration issue.
*   Open an Issue on GitHub, providing details on your OS, Java version, and Tomcat logs.
*   Include steps to reproduce the bug.

### 2. Suggesting Enhancements
*   Open an issue explaining the proposed feature and why it would benefit B.Tech students.
*   Detail potential UI changes or database modifications required.

### 3. Pull Requests
*   Fork the repository and create a branch named `feature/your-feature-name` or `bugfix/your-bug-name`.
*   Ensure that your changes follow the coding standards listed below.
*   Verify that your code compiles successfully using `mvn clean compile`.
*   Submit a Pull Request targeting the `main` branch.

---

## Coding Standards

### Java Code
*   Keep files focused. Do not combine multiple servlets or classes into single files.
*   Follow camelCase naming for variables and PascalCase for classes.
*   Avoid raw JDBC operations if possible, or ensure SQL statements use `PreparedStatement` to prevent SQL Injection.
*   Do not commit plain text database credentials. Utilize environment variable configurations.

### JSP & Frontend Code
*   Do not write inline CSS styles inside `<style>` tags in JSPs. All styles must go into the unified [style.css](file:///C:/Users/aryan/Study-AI/src/main/webapp/css/style.css).
*   Use standard semantic HTML tags.
*   Ensure the navigation sidebar is updated via the shared [sidebar.jsp](file:///C:/Users/aryan/Study-AI/src/main/webapp/includes/sidebar.jsp) include fragment rather than hardcoding it in views.

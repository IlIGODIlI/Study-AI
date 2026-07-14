# Installation and Setup Guide

Follow this guide to get **Study-AI (Edu Pilot)** up and running on your local development environment in under 10 minutes.

---

## 1. Prerequisites

Ensure your system has the following software installed:

*   **Java Development Kit (JDK)**: Version 17, 21, or newer (Java 25 recommended).
*   **Apache Maven**: Version 3.8 or newer (to compile and package dependencies).
*   **MySQL Server**: Version 8.0 or newer.
*   **Servlet Container**: Apache Tomcat 10.x or newer (compatible with Jakarta EE 10 / Servlet 6.0 specs).

---

## 2. Database Configuration

You must initialize your MySQL database instance using the corrected schema script provided in the repository.

1.  Open your command line or MySQL client and log in:
    ```bash
    mysql -u root -p
    ```
2.  Source the schema file:
    ```sql
    SOURCE config/schema.sql;
    ```
    This script will:
    *   Create a database named `ai_study_planner`.
    *   Initialize the `subjects` and `study_sessions` tables.
    *   Seed a default entry for the current date to allow daily logging of hours.

---

## 3. Database Credentials Configuration

By default, the application connects using:
*   **URL**: `jdbc:mysql://localhost:3306/ai_study_planner`
*   **User**: `root`
*   **Password**: `231912`

To override these parameters in production or custom development environments, set the following environment variables:

| Environment Variable | Description | Example Value |
| :--- | :--- | :--- |
| `DB_URL` | MySQL Connection URL | `jdbc:mysql://production-host:3306/ai_study_planner` |
| `DB_USER` | MySQL Username | `db_user` |
| `DB_PASSWORD` | MySQL Password | `supersecretpassword` |

On Windows, you can set them using PowerShell:
```powershell
$env:DB_URL="jdbc:mysql://localhost:3306/ai_study_planner"
$env:DB_USER="root"
$env:DB_PASSWORD="your_password"
```

---

## 4. Compile and Build with Maven

Compile the source code and build the deployable `.war` web archive:

1.  Open terminal at the project root directory.
2.  Run the Maven clean compile command:
    ```bash
    mvn clean package
    ```
3.  Upon success, the WAR file will be generated at:
    `target/ai-study-planner.war`

---

## 5. Deployment

### Method A: Deploy to Apache Tomcat (Standalone)
1.  Copy the generated `ai-study-planner.war` file.
2.  Paste it into your Tomcat installation's `webapps/` folder.
3.  Start Tomcat (`bin/startup.sh` or `bin/startup.bat`).
4.  Open your browser and navigate to:
    `http://localhost:8080/ai-study-planner`

### Method B: Deploy using IDE (IntelliJ IDEA / Eclipse)
1.  Open IntelliJ IDEA.
2.  Import this project by selecting the root `pom.xml`.
3.  Add a **Tomcat Server** configuration.
4.  Configure the deployment tab to deploy the `ai-study-planner:war exploded` artifact.
5.  Click Run/Debug.

# Installation

## You need

- JDK 17 or newer
- Maven 3.8 or newer
- MySQL 8.0.16 or newer (older versions ignore the `CHECK` rules)
- Tomcat 10.1 or newer (the app uses Servlet 6.0)

## 1. Create the database

```bash
mysql -u root -p < config/schema.sql
```

This creates `ai_study_planner` with two empty tables.

## 2. Set the connection

| Variable | Default |
|---|---|
| `DB_PASSWORD` | none, you must set it |
| `DB_USER` | `root` |
| `DB_URL` | `jdbc:mysql://localhost:3306/ai_study_planner` |

Set them in the same terminal that will start Tomcat.

```powershell
$env:DB_PASSWORD = "your_password"
```

```bash
export DB_PASSWORD="your_password"
```

## 3. Build and deploy

```bash
mvn clean package
```

Copy `target/ai-study-planner.war` into Tomcat's `webapps/` folder, start Tomcat, and open <http://localhost:8080/ai-study-planner>.

## Problems

- **"Set the DB_PASSWORD environment variable":** Tomcat was started from a terminal or service that doesn't have it.
- **"Access denied for user":** the user or password is wrong.
- **"Unknown database" or "Table doesn't exist":** run step 1.
- **404 for every page:** use Tomcat 10.1 or newer. Older versions can't run Servlet 6.0 apps.

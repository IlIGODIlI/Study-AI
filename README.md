# Study-AI (Edu Pilot)

[![Java CI with Maven](https://github.com/IlIGODIlI/Study-AI/actions/workflows/build.yml/badge.svg)](https://github.com/IlIGODIlI/Study-AI/actions/workflows/build.yml)

A small study planner for one student. You add subjects with an exam date, log your study hours, and it tells you which subject to study next and why.

The name says AI, but there is no machine learning here. Every suggestion comes from a few short formulas in [Planner.java](src/main/java/com/studyplanner/Planner.java), which are listed below.

## What it does

- **Study next:** picks the subject where low scores, high difficulty and a close exam add up to the most urgency.
- **Study log:** one entry per day. Logging the same day again replaces the hours.
- **Heatmap:** the last 84 days of study hours.
- **Goal page:** a rough projection of your score for a given number of hours a day.
- **Chart:** mastery against accuracy for every subject.

## The formulas

| Value | Formula |
|---|---|
| Readiness | `0.7 × accuracy + 0.3 × mastery` |
| Urgency | `(100 − readiness) × difficulty factor (1.0 to 1.4) × exam closeness (1.0 to 2.0 over the last 30 days)` |
| Projected score | `100 − (100 − readiness) × 0.92^hours per day` |

The weights and the 8% in the projection are assumptions. They haven't been checked against real results.

## Run it

You need JDK 17 or newer, Maven, MySQL 8.0.16 or newer, and Tomcat 10.1 or newer.

```bash
mysql -u root -p < config/schema.sql
mvn clean package
```

Set `DB_PASSWORD` before starting Tomcat (there is no default), then copy `target/ai-study-planner.war` into Tomcat's `webapps/` folder and open <http://localhost:8080/ai-study-planner>. The full steps are in [docs/INSTALLATION.md](docs/INSTALLATION.md).

`mvn package` also runs the unit tests and compiles every JSP, so a broken page fails the build.

## Limits

- One user and no login. Don't put it on a public server.
- The tests cover the formulas, form checks and escaping. Nothing tests the database code automatically.

## Credits

Concept and core logic by **Sanya Jaiswal**. Restructured with help from AI coding tools.

## License

[GNU GPL v3](LICENSE)

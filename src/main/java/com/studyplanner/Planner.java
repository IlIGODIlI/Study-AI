package com.studyplanner;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/** The planner's rules. No servlet or database code, so they can be tested directly. */
public final class Planner {

    static final int HEATMAP_DAYS = 84;
    static final int EXAM_HORIZON_DAYS = 30;

    private Planner() {
    }

    /** How ready a student is in one subject, from 0 to 100. */
    public static double readiness(Subject subject) {
        return subject.getAccuracy() * 0.7 + subject.getMasteryScore() * 0.3;
    }

    public static double averageReadiness(List<Subject> subjects) {
        return subjects.stream().mapToDouble(Planner::readiness).average().orElse(0);
    }

    public static Optional<Subject> strongest(List<Subject> subjects) {
        return subjects.stream().max(Comparator.comparingDouble(Planner::readiness));
    }

    /**
     * What to study next: low readiness, high difficulty and a close exam all raise the score.
     * Past exams score zero.
     */
    public static double urgency(Subject subject, LocalDate today) {
        long days = ChronoUnit.DAYS.between(today, LocalDate.parse(subject.getExamDate()));
        if (days < 0) {
            return 0;
        }
        double gap = 100 - readiness(subject);
        double difficulty = 1 + (subject.getDifficulty() - 1) * 0.1;                              // 1.0 to 1.4
        double closeness = 1 + Math.max(0, EXAM_HORIZON_DAYS - days) / (double) EXAM_HORIZON_DAYS; // 1.0 to 2.0
        return gap * difficulty * closeness;
    }

    public static Optional<Subject> studyNext(List<Subject> subjects, LocalDate today) {
        return subjects.stream()
                .filter(subject -> urgency(subject, today) > 0)
                .max(Comparator.comparingDouble(subject -> urgency(subject, today)));
    }

    public static String recommendation(List<Subject> subjects, LocalDate today) {
        if (subjects.isEmpty()) {
            return "Add a subject to get a suggestion.";
        }
        return studyNext(subjects, today).map(subject -> {
            long days = ChronoUnit.DAYS.between(today, LocalDate.parse(subject.getExamDate()));
            String when = days == 0 ? "today" : days == 1 ? "tomorrow" : "in " + days + " days";
            return String.format("Study %s next. You're at %.0f%% readiness and the exam is %s.",
                    subject.getName(), readiness(subject), when);
        }).orElse("No upcoming exams. Update your exam dates to get a suggestion.");
    }

    /**
     * A rough projection, not a prediction: each daily hour closes 8% of the gap to 100, and extra hours
     * help less and less. The 8% is an assumption that hasn't been checked against real results.
     */
    public static double projectedScore(double currentReadiness, double hoursPerDay) {
        return 100 - (100 - currentReadiness) * Math.pow(0.92, hoursPerDay);
    }

    /** One level (0 to 3) per day, oldest first, ending today. Days without an entry are 0. */
    public static List<Integer> heatmap(Map<LocalDate, Double> hoursByDay, LocalDate today) {
        List<Integer> levels = new ArrayList<>();
        for (int daysAgo = HEATMAP_DAYS - 1; daysAgo >= 0; daysAgo--) {
            double hours = hoursByDay.getOrDefault(today.minusDays(daysAgo), 0.0);
            levels.add(hours <= 0 ? 0 : hours < 2 ? 1 : hours < 4 ? 2 : 3);
        }
        return levels;
    }
}

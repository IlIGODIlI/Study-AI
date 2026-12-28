package com.studyplanner;

import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class PlannerTest {

    static final LocalDate TODAY = LocalDate.of(2027, 1, 4);

    static Subject subject(String name, int difficulty, int score, int daysUntilExam) {
        return new Subject(name, difficulty, score, score, TODAY.plusDays(daysUntilExam).toString());
    }

    @Test
    void strongestIsTheOneWithTheBestScores() {
        List<Subject> subjects = List.of(subject("Weak", 5, 20, 5), subject("Strong", 1, 90, 5));
        assertEquals("Strong", Planner.strongest(subjects).orElseThrow().getName());
        assertEquals("Weak", Planner.studyNext(subjects, TODAY).orElseThrow().getName());
    }

    @Test
    void aCloserExamWinsWhenScoresAreEqual() {
        List<Subject> subjects = List.of(subject("Later", 3, 50, 60), subject("Soon", 3, 50, 2));
        assertEquals("Soon", Planner.studyNext(subjects, TODAY).orElseThrow().getName());
    }

    @Test
    void pastExamsAreIgnored() {
        List<Subject> subjects = List.of(subject("Over", 5, 0, -1), subject("Ahead", 1, 80, 20));
        assertEquals("Ahead", Planner.studyNext(subjects, TODAY).orElseThrow().getName());
        assertTrue(Planner.recommendation(List.of(subject("Over", 5, 0, -1)), TODAY).startsWith("No upcoming"));
    }

    @Test
    void emptyPlannerDoesNotCrash() {
        assertEquals(0, Planner.averageReadiness(List.of()));
        assertTrue(Planner.studyNext(List.of(), TODAY).isEmpty());
        assertTrue(Planner.recommendation(List.of(), TODAY).startsWith("Add a subject"));
    }

    @Test
    void projectionStaysInRangeAndHasDiminishingReturns() {
        assertEquals(60, Planner.projectedScore(60, 0), 1e-9);
        double first = Planner.projectedScore(60, 1) - Planner.projectedScore(60, 0);
        double tenth = Planner.projectedScore(60, 10) - Planner.projectedScore(60, 9);
        assertTrue(first > tenth && tenth > 0);
        assertTrue(Planner.projectedScore(0, 24) < 100);
    }

    @Test
    void heatmapPutsHoursOnTheRightDay() {
        List<Integer> levels = Planner.heatmap(Map.of(TODAY, 5.0, TODAY.minusDays(2), 1.0), TODAY);
        assertEquals(Planner.HEATMAP_DAYS, levels.size());
        assertEquals(List.of(1, 0, 3), levels.subList(levels.size() - 3, levels.size()));
    }

    @Test
    void userTextCannotBecomeCode() {
        assertEquals("&lt;b&gt;&quot;&#39;&amp;", Web.escape("<b>\"'&"));
        String script = Web.script("</script>\"");
        assertFalse(script.contains("<") || script.substring(1, script.length() - 1).contains("\""));
    }

    @Test
    void numbersAreChecked() throws Exception {
        assertEquals(2.5, Web.number("hours", " 2.5 ", 0, 24));
        for (String bad : new String[]{null, "", "abc", "NaN", "-1", "25"}) {
            assertThrows(Web.BadInput.class, () -> Web.number("hours", bad, 0, 24));
        }
    }
}

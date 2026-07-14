package com.studyplanner;

/**
 * Model class representing an academic subject.
 */
public class Subject {
    private String name;
    private int difficulty;
    private int masteryScore;
    private double accuracy;
    private String examDate;

    public Subject(String name, int difficulty, int masteryScore, double accuracy, String examDate) {
        this.name = name;
        this.difficulty = difficulty;
        this.masteryScore = masteryScore;
        this.accuracy = accuracy;
        this.examDate = examDate;
    }

    public String getName() {
        return name;
    }

    public int getDifficulty() {
        return difficulty;
    }

    public int getMasteryScore() {
        return masteryScore;
    }

    public double getAccuracy() {
        return accuracy;
    }

    public String getExamDate() {
        return examDate;
    }
}

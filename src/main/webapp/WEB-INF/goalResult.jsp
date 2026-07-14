<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AI Prediction Result | AI Planner</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/all.min.css">
    
    <link rel="stylesheet" href="css/style.css">
</head>

<body>
    <div class="container animate-scalein">
        <%@ include file="../includes/sidebar.jsp" %>

    <div class="main-content">
        <div class="result-card">
            <div style="font-size: 50px; color: var(--accent-success); margin-bottom: 15px;">
                <i class="fas fa-check-circle"></i>
            </div>
            <h2 style="margin: 0; font-size: 24px;">AI Analysis Complete</h2>
            <p style="color: var(--text-muted); font-size: 14px;">Here is your projected academic trajectory</p>

            <div class="score-display">
                <span class="label">Target Goal</span>
                <span class="value" style="font-size: 28px; text-shadow: none; opacity: 0.8;">
                    <%= request.getAttribute("target") %>%
                </span>
                
                <div class="divider"></div>
                
                <span class="label">AI Predicted Score</span>
                <span class="value">
                    <%= request.getAttribute("predicted") %>%
                </span>
            </div>

            <p style="font-size: 13px; color: var(--text-muted); line-height: 1.5; padding: 0 10px;">
                <i class="fas fa-info-circle" style="color: var(--accent-neon);"></i> 
                Based on your current study hours and subject difficulty. Keep consistent to reach your target!
            </p>

            <a href="index.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i> Return to Menu
            </a>
        </div>
    </div>
    </div>

</body>
</html>
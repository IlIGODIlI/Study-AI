<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Score Projection | Edu Pilot</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/all.min.css">
    
    <link rel="stylesheet" href="css/style.css">
</head>

<body>
    <div class="container">
        <%@ include file="includes/sidebar.jsp" %>

    <div class="main-content">
        <div class="card">
            <div style="text-align: center; font-size: 40px; color: var(--accent-neon); margin-bottom: 10px;">
                <i class="fas fa-bullseye"></i>
            </div>
            <h2>Score Projection</h2>

            <form action="goal" method="post">
                <div class="input-group">
                    <label>Target Score (%)</label>
                    <input type="number" name="targetScore" min="0" max="100" step="0.1" placeholder="e.g. 95" required>
                </div>

                <div class="input-group">
                    <label>Daily Study Hours</label>
                    <input type="number" name="studyHours" min="0" max="24" placeholder="e.g. 4" step="0.1" required>
                </div>

                <button type="submit">
                    <i class="fas fa-wand-magic-sparkles"></i> Show projection
                </button>
            </form>

            <p class="info-text">
                A rough estimate from your average readiness and daily hours. Not a prediction of your exam result.
            </p>
        </div>
    </div>
    </div>

</body>
</html>
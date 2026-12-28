<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edu Pilot</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>

<body class="container-center">

<div class="main-wrapper animate-slideup">
    <div class="card-center">
        
        <div class="icon-box" style="font-size: 40px; color: var(--accent-neon); margin-bottom: 15px; filter: drop-shadow(var(--glow));">
            <i class="fas fa-brain"></i>
        </div>

        <h1 style="margin-bottom: 35px; font-size: 28px; font-weight: 800; letter-spacing: -0.5px; color: var(--accent-neon); text-shadow: 0 0 10px rgba(56, 189, 248, 0.2);">Edu Pilot</h1>

        <form action="addSubject.jsp">
            <button type="submit"><i class="fas fa-plus-circle"></i> Add Subject</button>
        </form>

        <form action="goal.jsp">
            <button type="submit"><i class="fas fa-magic"></i> Score Projection</button>
        </form>

        <form action="subjects">
            <button type="submit"><i class="fas fa-chart-pie"></i> View Dashboard</button>
        </form>

        <hr style="border: 0; border-top: 1px solid rgba(255,255,255,0.05); margin: 30px 0;">

        <h2 style="font-size: 18px; color: var(--text-main); margin-top: 30px; margin-bottom: 20px; font-weight: 600;">Record Study Session</h2>

        <form action="studySession" method="post">
            <label style="display: block; margin-bottom: 10px; color: var(--text-muted); font-size: 14px; text-align: left;"><i class="fas fa-clock"></i> Study Hours Today:</label>
            <input type="number" name="hours" min="0" max="24" step="0.25" placeholder="e.g. 5" required>
            <button type="submit" class="btn-save">Save Study Session</button>
        </form>

    </div>
</div>

</body>
</html>
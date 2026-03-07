<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AI Prediction Result | AI Planner</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/all.min.css">
    
    <style>
        :root {
            --bg-dark: #0f172a;
            --sidebar-dark: #1e293b;
            --card-dark: #1e293b;
            --accent-neon: #38bdf8;
            --accent-success: #10b981;
            --text-main: #f8fafc;
            --text-muted: #94a3b8;
            --glow: 0 0 25px rgba(56, 189, 248, 0.4);
        }

        body {
            margin: 0;
            font-family: 'Inter', system-ui, sans-serif;
            background-color: var(--bg-dark);
            color: var(--text-main);
            display: flex;
            min-height: 100vh;
        }

        /* --- UNIFIED SIDEBAR --- */
        .sidebar {
            width: 260px;
            background: var(--sidebar-dark);
            min-height: 100vh;
            position: fixed;
            border-right: 1px solid rgba(56, 189, 248, 0.1);
            z-index: 100;
        }

        .logo-area {
            padding: 30px 20px;
            font-size: 22px;
            font-weight: 800;
            color: var(--accent-neon);
            text-align: center;
            letter-spacing: 1px;
            text-shadow: 0 0 10px rgba(56, 189, 248, 0.3);
        }

        .nav-item {
            padding: 16px 25px;
            display: flex;
            align-items: center;
            color: var(--text-muted);
            text-decoration: none;
            transition: 0.3s;
            border-left: 4px solid transparent;
        }

        .nav-item:hover, .nav-item.active {
            background: rgba(56, 189, 248, 0.1);
            color: var(--text-main);
            border-left: 4px solid var(--accent-neon);
        }

        /* --- MAIN CONTENT --- */
        .main-content {
            flex: 1;
            margin-left: 260px;
            padding: 40px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .result-card {
            background: var(--card-dark);
            padding: 40px;
            border-radius: 28px;
            width: 100%;
            max-width: 450px;
            text-align: center;
            border: 1px solid rgba(56, 189, 248, 0.2);
            box-shadow: 0 30px 60px rgba(0,0,0,0.5);
            animation: scaleIn 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        @keyframes scaleIn {
            from { opacity: 0; transform: scale(0.9); }
            to { opacity: 1; transform: scale(1); }
        }

        .score-display {
            margin: 30px 0;
            padding: 20px;
            background: rgba(56, 189, 248, 0.05);
            border-radius: 20px;
            border: 1px dashed rgba(56, 189, 248, 0.3);
        }

        .value {
            font-size: 48px;
            font-weight: 900;
            color: var(--accent-neon);
            text-shadow: var(--glow);
            display: block;
        }

        .label {
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--text-muted);
            margin-bottom: 5px;
            display: block;
        }

        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            margin-top: 25px;
            padding: 12px 30px;
            background: rgba(255, 255, 255, 0.05);
            color: var(--text-main);
            text-decoration: none;
            border-radius: 12px;
            font-weight: 600;
            transition: 0.3s;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .back-btn:hover {
            background: var(--accent-neon);
            color: var(--bg-dark);
            box-shadow: var(--glow);
            border-color: var(--accent-neon);
        }

        .divider {
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(56, 189, 248, 0.3), transparent);
            margin: 20px 0;
        }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="logo-area">AI PLANNER</div>
        <a href="subjects" class="nav-item"><i class="fas fa-th-large"></i> Dashboard</a>
        <a href="addSubject.jsp" class="nav-item"><i class="fas fa-plus-circle"></i> Add Subject</a>
        <a href="goal.jsp" class="nav-item active"><i class="fas fa-magic"></i> Score Prediction</a>
        <a href="studySession.jsp" class="nav-item"><i class="fas fa-stopwatch"></i> Sessions</a>
    </div>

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

</body>
</html>
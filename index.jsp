<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AI Study Planner | Entry</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/all.min.css">
    
    <style>
        :root {
            /* Cyber-Slate Palette */
            --bg-dark: #0f172a;
            --card-dark: #1e293b;
            --accent-neon: #38bdf8; /* Neon Blue */
            --text-main: #f8fafc;
            --text-muted: #94a3b8;
            --input-bg: #334155;
            --glow: 0 0 20px rgba(56, 189, 248, 0.4);
        }

        body {
            margin: 0;
            font-family: 'Inter', system-ui, sans-serif;
            background: radial-gradient(circle at top right, #1e293b, #0f172a);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            color: var(--text-main);
            overflow: hidden;
        }

        /* Animation for entrance */
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .main-wrapper {
            animation: slideUp 0.7s ease-out;
            width: 100%;
            max-width: 400px;
            padding: 20px;
        }

        .container {
            background: var(--card-dark);
            padding: 40px;
            border-radius: 24px;
            text-align: center;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            border: 1px solid rgba(56, 189, 248, 0.1);
            position: relative;
        }

        /* Neon Glow Effect Top Decor */
        .container::before {
            content: '';
            position: absolute;
            top: -2px; left: 10%; right: 10%; height: 2px;
            background: var(--accent-neon);
            box-shadow: var(--glow);
        }

        h1 {
            margin-bottom: 35px;
            font-size: 28px;
            font-weight: 800;
            letter-spacing: -0.5px;
            color: var(--accent-neon);
            text-shadow: 0 0 10px rgba(56, 189, 248, 0.2);
        }

        h2 {
            font-size: 18px;
            color: var(--text-main);
            margin-top: 30px;
            margin-bottom: 20px;
            font-weight: 600;
        }

        button {
            width: 100%;
            padding: 14px;
            margin: 12px 0;
            border: none;
            border-radius: 12px;
            background: rgba(56, 189, 248, 0.1);
            color: var(--accent-neon);
            font-weight: 700;
            font-size: 15px;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            border: 1px solid rgba(56, 189, 248, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        button:hover {
            background: var(--accent-neon);
            color: var(--bg-dark);
            box-shadow: var(--glow);
            transform: translateY(-2px);
        }

        /* Specific style for the Save button to distinguish it */
        .btn-save {
            background: var(--accent-neon);
            color: var(--bg-dark);
            margin-top: 5px;
        }

        .btn-save:hover {
            filter: brightness(1.2);
        }

        label {
            display: block;
            margin-bottom: 10px;
            color: var(--text-muted);
            font-size: 14px;
            text-align: left;
        }

        input[type="number"] {
            width: 100%;
            padding: 14px;
            background: var(--input-bg);
            border: 1px solid rgba(255,255,255,0.05);
            border-radius: 12px;
            color: white;
            font-size: 16px;
            box-sizing: border-box;
            margin-bottom: 10px;
            transition: 0.3s;
        }

        input:focus {
            outline: none;
            border-color: var(--accent-neon);
            box-shadow: inset 0 0 5px rgba(56, 189, 248, 0.2);
        }

        .icon-box {
            font-size: 40px;
            color: var(--accent-neon);
            margin-bottom: 15px;
            filter: drop-shadow(var(--glow));
        }

    </style>
</head>

<body>

<div class="main-wrapper">
    <div class="container">
        
        <div class="icon-box">
            <i class="fas fa-brain"></i>
        </div>

        <h1>Edu Pilot</h1>

        <form action="addSubject.jsp">
            <button type="submit"><i class="fas fa-plus-circle"></i> Add Subject</button>
        </form>

        <form action="goal.jsp">
            <button type="submit"><i class="fas fa-magic"></i> Score Prediction</button>
        </form>

        <form action="subjects">
            <button type="submit"><i class="fas fa-chart-pie"></i> View Dashboard</button>
        </form>

        <hr style="border: 0; border-top: 1px solid rgba(255,255,255,0.05); margin: 30px 0;">

        <h2>Record Study Session</h2>

        <form action="studySession" method="post">
            <label><i class="fas fa-clock"></i> Study Hours Today:</label>
            <input type="number" name="hours" min="0" max="12" placeholder="e.g. 5" required>
            <button type="submit" class="btn-save">Save Study Session</button>
        </form>

    </div>
</div>

</body>
</html>
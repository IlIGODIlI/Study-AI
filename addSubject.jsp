<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Subject | AI Planner</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/all.min.css">
    
    <style>
        :root {
            --bg-dark: #0f172a;
            --sidebar-dark: #1e293b;
            --card-dark: #1e293b;
            --accent-neon: #38bdf8; /* Neon Blue */
            --text-main: #f8fafc;
            --text-muted: #94a3b8;
            --input-bg: #334155;
            --glow: 0 0 20px rgba(56, 189, 248, 0.4);
        }

        body {
            margin: 0;
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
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
            text-shadow: var(--glow);
        }

        .nav-item {
            padding: 16px 25px;
            display: flex;
            align-items: center;
            color: var(--text-muted);
            text-decoration: none;
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
        }

        .nav-item i { margin-right: 15px; width: 20px; }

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

        .card {
            background: var(--card-dark);
            padding: 40px;
            border-radius: 24px;
            width: 100%;
            max-width: 450px;
            border: 1px solid rgba(56, 189, 248, 0.1);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            animation: fadeIn 0.7s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 { 
            text-align: center; 
            margin-bottom: 25px; 
            color: var(--accent-neon);
            font-weight: 800;
        }

        .input-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-weight: 600;
            font-size: 14px;
            color: var(--text-muted);
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 12px;
            background: var(--input-bg);
            border: 1px solid rgba(255,255,255,0.05);
            border-radius: 10px;
            color: white;
            font-size: 15px;
            box-sizing: border-box;
            transition: 0.25s;
        }

        input:focus {
            outline: none;
            border-color: var(--accent-neon);
            box-shadow: var(--glow);
        }

        button {
            width: 100%;
            padding: 14px;
            margin-top: 20px;
            background: var(--accent-neon);
            color: var(--bg-dark);
            border: none;
            border-radius: 10px;
            font-weight: 700;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        button:hover {
            transform: translateY(-2px);
            box-shadow: var(--glow);
            filter: brightness(1.1);
        }

        /* Styling for the date picker icon color */
        input[type="date"]::-webkit-calendar-picker-indicator {
            filter: invert(1);
            cursor: pointer;
        }
    </style>

</head>

<body>

    <div class="sidebar">
        <div class="logo-area">Edu Pilot</div>
        <a href="subjects" class="nav-item"><i class="fas fa-th-large"></i> Dashboard</a>
        <a href="addSubject.jsp" class="nav-item active"><i class="fas fa-plus-circle"></i> Add Subject</a>
        <a href="goal.jsp" class="nav-item"><i class="fas fa-magic"></i> Score Prediction</a>
        <a href="studySession.jsp" class="nav-item"><i class="fas fa-stopwatch"></i> Sessions</a>
    </div>

    <div class="main-content">
        <div class="card">
            <div style="text-align: center; font-size: 40px; color: var(--accent-neon); margin-bottom: 10px;">
                <i class="fas fa-book-medical"></i>
            </div>
            <h2>Add Subject</h2>

            <form action="subjects" method="post">
                <div class="input-group">
                    <label>Subject Name</label>
                    <input type="text" name="subject" placeholder="Enter subject name" required>
                </div>

                <div class="input-group">
                    <label>Difficulty (1-5)</label>
                    <input type="number" name="difficulty" min="1" max="5" value="3">
                </div>

                <div class="input-group">
                    <label>Mastery Score (%)</label>
                    <input type="number" name="mastery_score" min="0" max="100" placeholder="e.g. 65">
                </div>

                <div class="input-group">
                    <label>Accuracy (%)</label>
                    <input type="number" step="0.1" name="accuracy" min="0" max="100" placeholder="e.g. 72.5">
                </div>

                <div class="input-group">
                    <label>Exam Date</label>
                    <input type="date" name="examDate">
                </div>

                <button type="submit">
                    <i class="fas fa-save"></i> Save Subject
                </button>
            </form>
        </div>
    </div>

</body>
</html>
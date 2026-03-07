<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.studyplanner.Subject" %>

<%
List<Subject> subjects = (List<Subject>) request.getAttribute("subjects");
if(subjects == null) subjects = new ArrayList<>();

Subject top = (Subject) request.getAttribute("topSubject");
Subject weak = (Subject) request.getAttribute("weakSubject");

Double efficiency = (Double) request.getAttribute("efficiency");
String recommendation = (String) request.getAttribute("recommendation");

List<Integer> activity = (List<Integer>) request.getAttribute("activity");
if(activity == null) activity = new ArrayList<>();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AI Dashboard | Cyber-Slate Edition</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/all.min.css">
    
    <style>
        :root {
            /* Cyber-Slate Palette */
            --bg-dark: #0f172a;
            --sidebar-dark: #1e293b;
            --card-dark: #1e293b;
            --accent-neon: #38bdf8; /* Neon Blue */
            --text-main: #f8fafc;
            --text-muted: #94a3b8;
            
            --box-red: #f43f5e;
            --box-purple: #818cf8;
            --box-orange: #fbbf24;
            --box-green: #10b981;
            
            --glow: 0 0 15px rgba(56, 189, 248, 0.3);
        }

        body {
            margin: 0;
            font-family: 'Inter', system-ui, sans-serif;
            background-color: var(--bg-dark);
            color: var(--text-main);
            display: flex;
        }

        /* --- SIDEBAR --- */
        .sidebar {
            width: 260px;
            background: var(--sidebar-dark);
            min-height: 100vh;
            color: white;
            padding: 20px 0;
            position: fixed;
            border-right: 1px solid rgba(56, 189, 248, 0.1);
        }

        .logo-area {
            padding: 30px 20px;
            text-align: center;
            font-size: 22px;
            font-weight: 800;
            color: var(--accent-neon);
            text-shadow: var(--glow);
            letter-spacing: 1px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
            margin-bottom: 20px;
        }

        .nav-item {
            padding: 16px 25px;
            display: flex;
            align-items: center;
            color: var(--text-muted);
            text-decoration: none;
            transition: all 0.3s;
            border-left: 4px solid transparent;
        }

        .nav-item i { margin-right: 15px; width: 20px; font-size: 18px; }

        .nav-item.active, .nav-item:hover {
            background: rgba(56, 189, 248, 0.1);
            color: var(--text-main);
            border-left: 4px solid var(--accent-neon);
        }

        /* --- MAIN CONTENT --- */
        .main-content {
            flex: 1;
            margin-left: 260px;
            padding: 30px;
        }

        .top-nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            background: var(--card-dark);
            padding: 15px 25px;
            border-radius: 16px;
            border: 1px solid rgba(56, 189, 248, 0.1);
        }

        .search-bar {
            background: #334155;
            padding: 10px 18px;
            border-radius: 10px;
            width: 320px;
            border: 1px solid rgba(255,255,255,0.05);
            color: white;
        }

        /* --- STAT CARDS --- */
        .stats-row {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: var(--card-dark);
            padding: 22px;
            border-radius: 20px;
            display: flex;
            align-items: center;
            border: 1px solid rgba(255,255,255,0.05);
            transition: transform 0.3s;
        }

        .stat-card:hover { transform: translateY(-5px); border-color: var(--accent-neon); }

        .stat-icon {
            width: 52px; height: 52px;
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            margin-right: 15px; font-size: 22px; color: white;
        }

        .stat-info h3 { margin: 0; font-size: 13px; color: var(--text-muted); text-transform: uppercase; }
        .stat-info p { margin: 5px 0 0; font-size: 24px; font-weight: 800; color: var(--text-main); }

        /* --- DASHBOARD GRID --- */
        .dashboard-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 25px;
        }

        .card {
            background: var(--card-dark);
            border-radius: 24px;
            padding: 25px;
            border: 1px solid rgba(56, 189, 248, 0.1);
            margin-bottom: 25px;
        }

        .card-header h2 { font-size: 18px; margin: 0; color: var(--accent-neon); }

        /* --- SCORER LIST --- */
        .scorer-item {
            padding: 16px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            margin-bottom: 12px;
            color: white;
            transition: 0.3s;
        }

        .scorer-img {
            width: 45px; height: 45px;
            border-radius: 50%;
            background: rgba(255,255,255,0.2);
            margin-right: 15px;
            display: flex; align-items: center; justify-content: center;
            font-weight: 900;
        }

        /* --- HEATMAP --- */
        .heatmap-container { display: flex; flex-wrap: wrap; gap: 6px; }
        .heat-square { width: 16px; height: 16px; border-radius: 3px; background: #334155; }
        .h-l1 { background: #1e3a8a; } .h-l2 { background: #3b82f6; } .h-l3 { background: #60a5fa; }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="logo-area">Edu Pilot  </div>
        <a href="index.jsp" class="nav-item"><i class="fas fa-home"></i> Home</a>
        <a href="subjects" class="nav-item active"><i class="fas fa-th-large"></i> Dashboard</a>
        <a href="addSubject.jsp" class="nav-item"><i class="fas fa-plus-circle"></i> Add Subject</a>
        <a href="goal.jsp" class="nav-item"><i class="fas fa-magic"></i> Score Predictor</a>
    </div>

    <div class="main-content">
        <div class="top-nav">
            <input type="text" class="search-bar" placeholder="Search insights...">
            <div class="user-profile">
                <i class="fas fa-bell" style="margin-right: 20px; color: var(--accent-neon);"></i>
                <strong>Student Portal</strong>
            </div>
        </div>

        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-icon" style="background: var(--box-red);"><i class="fas fa-book-open"></i></div>
                <div class="stat-info"><h3>Subjects</h3><p><%= subjects.size() %></p></div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="background: var(--box-purple);"><i class="fas fa-award"></i></div>
                <div class="stat-info"><h3>Best</h3><p><%= (top!=null)?top.getName():"N/A" %></p></div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="background: var(--box-orange);"><i class="fas fa-bolt"></i></div>
                <div class="stat-info"><h3>Efficiency</h3><p><%= (efficiency!=null)?String.format("%.1f",efficiency):"0" %>%</p></div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="background: var(--box-green);"><i class="fas fa-star"></i></div>
                <div class="stat-info"><h3>Mastery</h3><p><%= (top!=null)?top.getMasteryScore():"0" %>%</p></div>
            </div>
        </div>

        <div class="dashboard-grid">
            <div class="left-col">
                <div class="card">
                    <div class="card-header"><h2>Performance Metrics</h2></div>
                    <div style="height: 300px;"><canvas id="chart"></canvas></div>
                </div>

                <div class="card">
                    <div class="card-header"><h2>Consistency Heatmap</h2></div>
                    <div class="heatmap-container">
                        <% for(int i=0; i<84; i++) { 
                            String hCls = "";
                            if(i < activity.size()){
                                int lvl = activity.get(i);
                                if(lvl==1) hCls="h-l1"; else if(lvl==2) hCls="h-l2"; else if(lvl>=3) hCls="h-l3";
                            }
                        %>
                            <div class="heat-square <%=hCls%>"></div>
                        <% } %>
                    </div>
                </div>
            </div>

            <div class="right-col">
                <div class="card" style="background: rgba(56, 189, 248, 0.05); border-left: 5px solid var(--accent-neon);">
                    <div class="card-header"><h2 style="color: var(--accent-neon);"><i class="fas fa-microchip"></i> AI Insight</h2></div>
                    <p style="font-size: 14px; line-height: 1.6; color: var(--text-muted); margin-top: 15px;">
                        <%= (recommendation!=null)?recommendation:"Analyzing your study patterns for peak performance..." %>
                    </p>
                </div>

                <div class="card">
                    <div class="card-header"><h2>Top Subjects</h2></div>
                    <div class="top-scorers-list" style="margin-top: 20px;">
                        <% if(top != null) { %>
                        <div class="scorer-item" style="background: var(--box-green);">
                            <div class="scorer-img">#1</div>
                            <div>
                                <div style="font-weight: 800;"><%= top.getName() %></div>
                                <div style="font-size: 12px; opacity: 0.8;"><%= top.getMasteryScore() %>% Mastery</div>
                            </div>
                        </div>
                        <% } %>

                        <% if(weak != null) { %>
                        <div class="scorer-item" style="background: var(--box-red);">
                            <div class="scorer-img">!</div>
                            <div>
                                <div style="font-weight: 800;"><%= weak.getName() %></div>
                                <div style="font-size: 12px; opacity: 0.8;">Needs Focus: <%= weak.getAccuracy() %>% Accuracy</div>
                            </div>
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        const ctx = document.getElementById('chart').getContext('2d');
        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: [<% for(int i=0;i<subjects.size();i++){ out.print("\""+subjects.get(i).getName()+"\""); if(i<subjects.size()-1) out.print(","); } %>],
                datasets: [{
                    label: 'Mastery',
                    data: [<% for(int i=0;i<subjects.size();i++){ out.print(subjects.get(i).getMasteryScore()); if(i<subjects.size()-1) out.print(","); } %>],
                    backgroundColor: '#38bdf8',
                    borderRadius: 6
                }, {
                    label: 'Accuracy',
                    data: [<% for(int i=0;i<subjects.size();i++){ out.print(subjects.get(i).getAccuracy()); if(i<subjects.size()-1) out.print(","); } %>],
                    backgroundColor: '#10b981',
                    borderRadius: 6
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: { 
                    y: { beginAtZero: true, max: 100, grid: { color: 'rgba(255,255,255,0.05)' }, ticks: { color: '#94a3b8' } },
                    x: { grid: { display: false }, ticks: { color: '#94a3b8' } }
                },
                plugins: { legend: { labels: { color: '#f8fafc' } } }
            }
        });
    </script>
</body>
</html>
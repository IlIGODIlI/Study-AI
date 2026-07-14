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
    
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="includes/sidebar.jsp" %>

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
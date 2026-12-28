<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String uri = request.getRequestURI();
    boolean isDashboard = uri.contains("subjects") || uri.endsWith("/result.jsp");
    boolean isAddSubject = uri.contains("addSubject.jsp");
    boolean isGoal = uri.contains("goal.jsp") || uri.contains("goalResult.jsp") || uri.contains("goal");
    boolean isHome = uri.contains("index.jsp") || uri.endsWith("/") || uri.endsWith("/Study-AI");
%>
<div class="sidebar">
    <div class="logo-area">Edu Pilot</div>
    <a href="index.jsp" class="nav-item <%= isHome ? "active" : "" %>">
        <i class="fas fa-home"></i> Home
    </a>
    <a href="subjects" class="nav-item <%= isDashboard ? "active" : "" %>">
        <i class="fas fa-th-large"></i> Dashboard
    </a>
    <a href="addSubject.jsp" class="nav-item <%= isAddSubject ? "active" : "" %>">
        <i class="fas fa-plus-circle"></i> Add Subject
    </a>
    <a href="goal.jsp" class="nav-item <%= isGoal ? "active" : "" %>">
        <i class="fas fa-magic"></i> Score Projection
    </a>
</div>

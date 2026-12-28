<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Subject | Edu Pilot</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/all.min.css">
    
    <link rel="stylesheet" href="css/style.css">
</head>

<body>
    <div class="container">
        <%@ include file="includes/sidebar.jsp" %>

    <div class="main-content">
        <div class="card">
            <div style="text-align: center; font-size: 40px; color: var(--accent-neon); margin-bottom: 10px;">
                <i class="fas fa-book-medical"></i>
            </div>
            <h2>Add Subject</h2>

            <form action="subjects" method="post">
                <div class="input-group">
                    <label>Subject Name</label>
                    <input type="text" name="subject" maxlength="100" placeholder="Enter subject name" required>
                </div>

                <div class="input-group">
                    <label>Difficulty (1-5)</label>
                    <input type="number" name="difficulty" min="1" max="5" value="3">
                </div>

                <div class="input-group">
                    <label>Mastery Score (%)</label>
                    <input type="number" name="mastery_score" min="0" max="100" placeholder="e.g. 65" required>
                </div>

                <div class="input-group">
                    <label>Accuracy (%)</label>
                    <input type="number" step="0.1" name="accuracy" min="0" max="100" placeholder="e.g. 72.5" required>
                </div>

                <div class="input-group">
                    <label>Exam Date</label>
                    <input type="date" name="examDate" required>
                </div>

                <button type="submit">
                    <i class="fas fa-save"></i> Save Subject
                </button>
            </form>
        </div>
    </div>
    </div>

</body>
</html>
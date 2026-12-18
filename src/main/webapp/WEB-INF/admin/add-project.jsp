
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Project | FADED Production</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="admin-dashboard-page">

<div class="admin-main">

    <div class="admin-topbar">
        <h2>Add New Project</h2>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Back to Dashboard</a>
    </div>

    <div class="admin-welcome">
        <h1>Create a Project</h1>
        <p>Add a new project to your FADED Production portfolio.</p>
    </div>

    <div class="admin-stat-card">

        <% if (request.getParameter("success") != null) { %>
        <p style="color: #4caf50;">Project added successfully!</p>
        <% } %>

        <% if (request.getParameter("error") != null) { %>
        <p style="color: #ff4b28;">Please fill in all fields.</p>
        <% } %>

        <form action="${pageContext.request.contextPath}/admin/add-project"
              method="post"
              enctype="multipart/form-data">
            <input type="hidden" name="csrfToken"
                   value="<%= org.example.fadedproduction.admin.CsrfProtection.getToken(request) %>">

            <label>Project Title</label>
            <input type="text" name="title" placeholder="Enter project title" required>

            <br><br>

            <label>Project Category</label>
            <select name="category" required>
                <option value="">Select Category</option>
                <option value="Film">Film</option>
                <option value="Advertisement">Advertisement</option>
                <option value="Music Video">Music Video</option>
                <option value="Photography">Photography</option>
                <option value="Documentary">Documentary</option>
                <option value="Other">Other</option>
            </select>

            <br><br>

            <label>Project Description</label>
            <textarea name="description" rows="6"
                      placeholder="Describe your project..." required></textarea>

            <br><br>

            <label>Project Cover Image</label>
            <input type="file" name="coverImage"
                   accept="image/jpeg,image/png,image/webp">

            <button type="submit">Save Project</button>

        </form>

    </div>

</div>

</body>
</html>

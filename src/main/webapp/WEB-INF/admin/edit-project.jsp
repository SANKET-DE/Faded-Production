<%@ page import="org.example.fadedproduction.admin.HtmlUtils" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.fadedproduction.admin.Project" %>

<%
    Project project = (Project) request.getAttribute("project");

    if (project == null) {
        response.sendRedirect(request.getContextPath() + "/admin/projects");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Project | FADED Production</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="admin-dashboard-page">

<div class="admin-main">

    <div class="admin-topbar">
        <h2>Edit Project</h2>
        <a href="${pageContext.request.contextPath}/admin/projects">Back to Projects</a>
    </div>

    <div class="admin-welcome">
        <h1>Edit Your Project</h1>
        <p>Update your project information.</p>
    </div>

    <div class="admin-stat-card">

        <form action="${pageContext.request.contextPath}/admin/edit-project" method="post">

            <input type="hidden" name="csrfToken"
                   value="<%= org.example.fadedproduction.admin.CsrfProtection.getToken(request) %>">

            <input type="hidden" name="id"
                   value="<%= HtmlUtils.escape(project.getId()) %>">

            <label>Project Title</label>
            <input type="text" name="title"
                   value="<%= HtmlUtils.escape(project.getTitle()) %>" required>

            <br><br>

            <label>Project Category</label>
            <select name="category" required>
                <option value="Film" <%= "Film".equals(project.getCategory()) ? "selected" : "" %>>Film</option>
                <option value="Advertisement" <%= "Advertisement".equals(project.getCategory()) ? "selected" : "" %>>Advertisement</option>
                <option value="Music Video" <%= "Music Video".equals(project.getCategory()) ? "selected" : "" %>>Music Video</option>
                <option value="Photography" <%= "Photography".equals(project.getCategory()) ? "selected" : "" %>>Photography</option>
                <option value="Documentary" <%= "Documentary".equals(project.getCategory()) ? "selected" : "" %>>Documentary</option>
                <option value="Other" <%= "Other".equals(project.getCategory()) ? "selected" : "" %>>Other</option>
            </select>

            <br><br>

            <label>Project Description</label>
            <textarea name="description" rows="6" required><%= HtmlUtils.escape(project.getDescription()) %></textarea>

            <br><br>

            <button type="submit">Update Project</button>

        </form>

    </div>

</div>

</body>
</html>

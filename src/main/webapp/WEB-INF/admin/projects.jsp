<%@ page import="org.example.fadedproduction.admin.HtmlUtils" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.fadedproduction.admin.Project" %>

<%
    List<Project> projects = (List<Project>) request.getAttribute("projects");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Projects | FADED Production</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="admin-dashboard-page">

<div class="admin-main">

    <div class="admin-topbar">
        <h2>Manage Projects</h2>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
    </div>

    <div class="admin-welcome">
        <h1>Your Projects</h1>
        <p>Manage the projects displayed in your portfolio.</p>
    </div>

    <div class="admin-stat-card">

        <a href="${pageContext.request.contextPath}/admin/add-project">
            + Add New Project
        </a>

        <br><br>

        <% if (projects == null || projects.isEmpty()) { %>

        <p>No projects have been added yet.</p>

        <% } else { %>

        <% for (Project project : projects) { %>

        <div class="admin-stat-card">

            <h3><%= HtmlUtils.escape(project.getTitle()) %></h3>

            <p><strong>Category:</strong> <%= HtmlUtils.escape(project.getCategory()) %></p>

            <p><%= HtmlUtils.escape(project.getDescription()) %></p>

            <small>Created: <%= HtmlUtils.escape(project.getDate()) %></small>

            <br><br>

            <a href="${pageContext.request.contextPath}/admin/edit-project?id=<%= java.net.URLEncoder.encode(project.getId(), "UTF-8") %>">
                Edit Project
            </a>

            <br><br>

            <a href="${pageContext.request.contextPath}/admin/albums?projectId=<%= java.net.URLEncoder.encode(project.getId(), "UTF-8") %>">
                Manage Albums
            </a>

            <form action="${pageContext.request.contextPath}/admin/delete-project"
                  method="post"
                  onsubmit="return confirm('Are you sure you want to delete this project?');">

                <input type="hidden" name="csrfToken"
                       value="<%= org.example.fadedproduction.admin.CsrfProtection.getToken(request) %>">

                <input type="hidden" name="id"
                       value="<%= HtmlUtils.escape(project.getId()) %>">

                <button type="submit">Delete Project</button>

            </form>

        </div>

        <% } %>

        <% } %>

    </div>

</div>

</body>
</html>

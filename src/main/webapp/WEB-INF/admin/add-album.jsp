<%@ page import="org.example.fadedproduction.admin.HtmlUtils" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Add Album | FADED Production</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="admin-dashboard-page">

<div class="admin-main">

    <div class="admin-topbar">
        <h2>Add New Album</h2>
        <a href="${pageContext.request.contextPath}/admin/projects">Back to Projects</a>
    </div>

    <div class="admin-welcome">
        <h1>Create an Album</h1>
        <p>Add an album inside your selected project.</p>
    </div>

    <div class="admin-stat-card">

        <form action="${pageContext.request.contextPath}/admin/add-album"
              method="post">

            <input type="hidden" name="csrfToken"
                   value="<%= org.example.fadedproduction.admin.CsrfProtection.getToken(request) %>">
            <input type="hidden" name="projectId"
                   value="<%= HtmlUtils.escape(request.getParameter("projectId")) %>">

            <label>Album Title</label>
            <input type="text" name="title"
                   placeholder="Enter album title" required>

            <br><br>

            <label>Album Description</label>
            <textarea name="description" rows="5"
                      placeholder="Describe this album..." required></textarea>

            <br><br>

            <button type="submit">Create Album</button>

        </form>

    </div>

</div>

</body>
</html>

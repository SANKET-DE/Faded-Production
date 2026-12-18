
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (!Boolean.TRUE.equals(session.getAttribute("adminLoggedIn"))) {
        response.sendRedirect(request.getContextPath() + "/admin/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FADED Admin Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="admin-dashboard-page">

<div class="admin-sidebar">

    <h1>FADED<span>.</span></h1>
    <p>ADMINISTRATION</p>

    <nav>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="active">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/projects">Projects</a>
        <a href="${pageContext.request.contextPath}/admin/add-project">Add Project</a>
        <a href="${pageContext.request.contextPath}/home">View Website</a>
    </nav>

    <form action="${pageContext.request.contextPath}/admin/logout" method="post">

        <input type="hidden" name="csrfToken"
               value="<%= org.example.fadedproduction.admin.CsrfProtection.getToken(request) %>">

        <button type="submit" class="admin-logout">
            Logout
        </button>

    </form>

</div>

<div class="admin-main">

    <header class="admin-topbar">
        <div>
            <h2>Dashboard</h2>
            <p>Welcome to FADED Production administration.</p>
        </div>
        <span>ADMIN</span>
    </header>

    <section class="admin-welcome">
        <p>WELCOME BACK</p>
        <h1>Manage Your Creative World.</h1>
        <p>Control your projects, albums and visual stories from one place.</p>
    </section>

    <section class="admin-stats">

        <div class="admin-stat-card">
            <p>TOTAL PROJECTS</p>
            <h2>--</h2>
        </div>

        <div class="admin-stat-card">
            <p>PHOTO ALBUMS</p>
            <h2>--</h2>
        </div>

        <div class="admin-stat-card">
            <p>PHOTOS UPLOADED</p>
            <h2>--</h2>
        </div>

    </section>

    <section class="admin-quick-actions">

        <h2>Quick Actions</h2>

        <div class="admin-action-grid">

            <a href="${pageContext.request.contextPath}/admin/add-project">
                <span>+</span>
                <h3>Add New Project</h3>
                <p>Create a new portfolio project.</p>
            </a>

            <a href="${pageContext.request.contextPath}/admin/projects">
                <span>↗</span>
                <h3>Manage Projects</h3>
                <p>Edit or remove existing projects.</p>
            </a>

        </div>

    </section>

</div>

</body>
</html>

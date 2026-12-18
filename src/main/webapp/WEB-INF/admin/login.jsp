
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FADED Admin Login</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="admin-login-page">

<div class="admin-login-container">

    <div class="admin-login-box">

        <h1>FADED<span>.</span></h1>

        <p class="admin-subtitle">PRODUCTION ADMINISTRATION</p>

        <h2>Welcome Back</h2>

        <p class="admin-description">
            Sign in to manage your production portfolio.
        </p>

        <% if ("1".equals(request.getParameter("error"))) { %>
        <p class="login-error">Invalid username or password.</p>
        <% } %>

        <form action="${pageContext.request.contextPath}/admin/login" method="post">

            <label>Username</label>
            <input type="text" name="username"
                   placeholder="Enter username" required>

            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Enter password" required>

            <button type="submit">SIGN IN</button>

        </form>

        <a href="${pageContext.request.contextPath}/home"
           class="back-to-site">
            ← Back to website
        </a>

    </div>

</div>

</body>
</html>

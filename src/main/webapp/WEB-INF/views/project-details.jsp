<%@ page import="org.example.fadedproduction.admin.HtmlUtils" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.fadedproduction.admin.Project" %>
<%@ page import="org.example.fadedproduction.admin.Album" %>
<%@ page import="java.util.List" %>

<%
    Project project = (Project) request.getAttribute("project");
    List<Album> albums = project.getAlbums();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= HtmlUtils.escape(project.getTitle()) %> | FADED Production</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<nav class="navbar">
    <a href="${pageContext.request.contextPath}/home" class="logo">FADED<span>.</span></a>
    <button class="menu-toggle" id="menuToggle">☰</button>

    <div class="nav-links" id="navLinks">
        <a href="${pageContext.request.contextPath}/home">Home</a>
        <a href="${pageContext.request.contextPath}/about">About</a>
        <a href="${pageContext.request.contextPath}/work">Work</a>
        <a href="${pageContext.request.contextPath}/services">Services</a>
        <a href="${pageContext.request.contextPath}/contact">Contact</a>
    </div>
</nav>

<section class="project-page-hero">
    <div class="project-page-content"><p class="project-category"><%= HtmlUtils.escape(project.getCategory()) %></p>
        <h1><%= HtmlUtils.escape(project.getTitle()) %></h1>
        <p class="project-description"><%= HtmlUtils.escape(project.getDescription()) %></p>
    </div>
</section>

<section class="project-albums-section">

    <div class="project-albums-heading">
        <div>
            <p class="project-category">EXPLORE THE COLLECTION</p>
            <h2>PROJECT <span>ALBUMS</span></h2>
        </div>
        <p>Every album captures a different story.</p>
    </div>

    <div class="project-albums-grid">

        <% if (albums.isEmpty()) { %>
        <p>No albums available yet.</p>
        <% } else { %>

        <% for (Album album : albums) { %>

        <a href="${pageContext.request.contextPath}/album-details?projectId=<%= java.net.URLEncoder.encode(project.getId(), "UTF-8") %>&albumId=<%= java.net.URLEncoder.encode(album.getId(), "UTF-8") %>"
           class="project-album-card"
           style="text-decoration:none;color:inherit;">

            <h3><%= HtmlUtils.escape(album.getTitle()) %></h3>
            <p><%= HtmlUtils.escape(album.getDescription()) %></p>
            <span><%= album.getPhotos().size() %> PHOTOS</span>

        </a>

        <% } %>

        <% } %>

    </div>

</section>

<footer class="footer">
    <div class="footer-content">
        <a href="${pageContext.request.contextPath}/home" class="logo">FADED<span>.</span></a>
        <p>We make visions real.</p>
        <p>© <span id="year"></span> FADED Production. All rights reserved.</p>
    </div>
</footer>

<script src="${pageContext.request.contextPath}/js/script.js" defer></script>

</body>
</html>

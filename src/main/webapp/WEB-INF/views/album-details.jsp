<%@ page import="org.example.fadedproduction.admin.HtmlUtils" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.fadedproduction.admin.Project" %>
<%@ page import="org.example.fadedproduction.admin.Album" %>
<%@ page import="org.example.fadedproduction.admin.Photo" %>
<%@ page import="java.util.List" %>

<%
    Project project = (Project) request.getAttribute("project");
    Album album = (Album) request.getAttribute("album");
    List<Photo> photos = album.getPhotos();
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title><%= HtmlUtils.escape(album.getTitle()) %> | FADED Production</title>project-page-hero

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<nav class="navbar">
    <a href="${pageContext.request.contextPath}/home" class="logo">FADED<span>.</span></a>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/home">Home</a>
        <a href="${pageContext.request.contextPath}/about">About</a>
        <a href="${pageContext.request.contextPath}/work">Work</a>
        <a href="${pageContext.request.contextPath}/services">Services</a>
        <a href="${pageContext.request.contextPath}/contact">Contact</a>
    </div>
</nav>

<section class="project-page-hero">

    <div class="project-page-content">

        <p class="project-category">
            <%= HtmlUtils.escape(project.getTitle()) %>
        </p>

        <h1><%= HtmlUtils.escape(album.getTitle()) %></h1>

        <p class="project-description">
            <%= HtmlUtils.escape(album.getDescription()) %>
        </p>

    </div>

</section>

<section class="project-albums-section">

    <div class="project-albums-heading">
        <div>
            <p class="project-category">THE COLLECTION</p>
            <h2>PHOTO <span>GALLERY</span></h2>
        </div>

        <p><%= photos.size() %> Photographs</p>
    </div>

    <div class="project-albums-grid">

        <% if (photos.isEmpty()) { %>

        <p>No photographs available yet.</p>

        <% } else { %>

        <% for (Photo photo : photos) { %>

        <div class="project-album-card">

            <img src="${pageContext.request.contextPath}/album-image?projectId=<%= java.net.URLEncoder.encode(project.getId(), "UTF-8") %>&albumId=<%= java.net.URLEncoder.encode(album.getId(), "UTF-8") %>&file=<%= java.net.URLEncoder.encode(photo.getFileName(), "UTF-8") %>"
                 alt="<%= HtmlUtils.escape(photo.getCaption()) %>"
                 style="width:100%;height:250px;object-fit:cover;">

            <h3><%= HtmlUtils.escape(photo.getCaption()) %></h3>

            <p><%= HtmlUtils.escape(photo.getDescription()) %></p>

        </div>

        <% } %>

        <% } %>

    </div>

    <div style="margin-top:40px;">
        <a href="${pageContext.request.contextPath}/project-details?id=<%= java.net.URLEncoder.encode(project.getId(), "UTF-8") %>">
            ← Back to Project
        </a>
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

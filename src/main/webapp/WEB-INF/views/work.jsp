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
    <title>Our Work | FADED Production</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<nav class="navbar">
    <a href="${pageContext.request.contextPath}/home" class="logo">FADED<span>.</span></a>

    <button class="menu-toggle" id="menuToggle">☰</button>

    <div class="nav-links" id="navLinks">
        <a href="${pageContext.request.contextPath}/home">Home</a>
        <a href="${pageContext.request.contextPath}/about">About</a>
        <a href="${pageContext.request.contextPath}/work" class="active">Work</a>
        <a href="${pageContext.request.contextPath}/services">Services</a>
        <a href="${pageContext.request.contextPath}/contact">Contact</a>
    </div>
</nav>

<section class="page-hero">
    <div class="page-hero-content reveal">
        <p class="section-label">OUR PORTFOLIO</p>
        <h1>SELECTED <span>WORK.</span></h1>
        <p>
            Every frame tells a story.
            Explore the creativity, passion and vision behind our work.
        </p>
    </div>
</section>

<section class="featured work-page">

    <div class="section-heading reveal">
        <div>
            <p class="section-label">WHAT WE CREATE</p>
            <h2>OUR <span>PROJECTS</span></h2>
        </div>
        <p>Ideas transformed into visual experiences.</p>
    </div>

    <div class="work-grid">

        <% if (projects == null || projects.isEmpty()) { %>

        <p>No projects available at the moment.</p>

        <% } else { %>

        <% int number = 1; %>

        <% for (Project project : projects) { %>

        <a href="${pageContext.request.contextPath}/project-details?id=<%= java.net.URLEncoder.encode(project.getId(), "UTF-8") %>"
           class="work-card reveal"
           style="text-decoration:none;color:inherit;">

            <div class="work-image">

                <% if (project.getCoverImage() != null
                        && !project.getCoverImage().isEmpty()) { %>

                <img src="${pageContext.request.contextPath}/project-image?projectId=<%= java.net.URLEncoder.encode(project.getId(), "UTF-8") %>&fileName=<%= java.net.URLEncoder.encode(project.getCoverImage(), "UTF-8") %>"
                     alt="<%= HtmlUtils.escape(project.getTitle()) %>">

                <% } else { %>

                <div style="width:100%;height:100%;background:#191919;"></div>

                <% } %>

                <span class="work-number">
                            <%= String.format("%02d", number) %>
                        </span>

            </div>

            <div class="work-info">

                <div>
                    <h3><%= HtmlUtils.escape(project.getTitle()) %></h3>
                    <p><%= HtmlUtils.escape(project.getCategory()) %></p>
                </div>

                <span class="work-arrow">↗</span>

            </div>
        </a>


        <% number++; %>

        <% } %>

        <% } %>

    </div>

</section>

<section class="contact-cta reveal">
    <p class="section-label">HAVE A PROJECT IN MIND?</p>
    <h2>LET'S CREATE<br><span>SOMETHING GREAT.</span></h2>
    <a href="${pageContext.request.contextPath}/contact" class="btn-primary">
        START A PROJECT ↗
    </a>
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

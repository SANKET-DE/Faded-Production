
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact | FADED Production</title>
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
        <a href="${pageContext.request.contextPath}/contact" class="active">Contact</a>
    </div>
</nav>

<section class="page-hero">
    <div class="page-hero-content reveal">
        <p class="section-label">GET IN TOUCH</p>
        <h1>LET'S <span>TALK.</span></h1>
        <p>Have a story to tell or an idea to bring to life? We'd love to hear from you.</p>
    </div>
</section>

<section class="contact-page">

    <div class="contact-info reveal">
        <p class="section-label">CONTACT FADED</p>
        <h2>LET'S CREATE<br><span>SOMETHING REAL.</span></h2>
        <p class="contact-description">
            Tell us about your project. Whether it's a film, brand campaign,
            photography or a creative idea, let's make it happen.
        </p>

        <div class="contact-detail">
            <span>EMAIL</span>
            <p>
                <a href="mailto:fadedproduction06@gmail.com">
                    fadedproduction06@gmail.com
                </a>
            </p>
        </div>

        <div class="contact-detail">
            <span>LOCATION</span>
            <p>NorthEast India</p>
        </div>

        <div class="contact-detail">
            <span>FOLLOW US</span>
            <p><a href="https://www.instagram.com/fadedproduction_/?utm_source=ig_web_button_share_sheet" target="_blank">Instagram ↗</a></p>
        </div>
    </div>

    <div class="contact-form-container reveal">
        <form class="contact-form" action="${pageContext.request.contextPath}/send-message" method="post">

            <% if ("success".equals(request.getParameter("status"))) { %>
            <p style="color:#4caf50;">Your message has been submitted successfully!</p>
            <% } else if ("error".equals(request.getParameter("status"))) { %>
            <p style="color:#ff4b28;">Please fill in all the required fields.</p>
            <% } %>

            <label for="name">YOUR NAME</label>
            <input type="text" id="name" name="name"
                   placeholder="Enter your name" required>

            <label for="email">EMAIL ADDRESS</label>
            <input type="email" id="email" name="email"
                   placeholder="Enter your email" required>

            <label for="service">WHAT DO YOU NEED?</label>
            <select id="service" name="service" required>
                <option value="">Select a service</option>
                <option>Film Production</option>
                <option>Video Production</option>
                <option>Photography</option>
                <option>Video Editing</option>
                <option>Creative Direction</option>
                <option>Social Media Content</option>
                <option>Other</option>
            </select>

            <label for="message">TELL US ABOUT YOUR PROJECT</label>
            <textarea id="message" name="message" rows="5"
                      placeholder="Write your message..." required></textarea>

            <button type="submit" class="btn-primary">SEND MESSAGE ↗</button>

            <p class="form-note">We'll get back to you as soon as possible.</p>
        </form>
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

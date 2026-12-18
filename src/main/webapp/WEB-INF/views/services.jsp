
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Services | FADED Production</title>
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
        <a href="${pageContext.request.contextPath}/services" class="active">Services</a>
        <a href="${pageContext.request.contextPath}/contact">Contact</a>
    </div>
</nav>

<section class="page-hero">
    <div class="page-hero-content reveal">
        <p class="section-label">WHAT WE DO</p>
        <h1>OUR <span>SERVICES.</span></h1>
        <p>From the first idea to the final frame, we bring creative visions to life.</p>
    </div>
</section>

<section class="services-page">
    <div class="section-heading reveal">
        <div>
            <p class="section-label">OUR EXPERTISE</p>
            <h2>CREATIVE <span>SOLUTIONS</span></h2>
        </div>
        <p>We combine creativity, storytelling and technology to create meaningful visual experiences.</p>
    </div>

    <div class="services-grid">

        <div class="service-card reveal">
            <span class="service-number">01</span>
            <div class="service-icon">🎬</div>
            <h3>Film Production</h3>
            <p>We produce cinematic films that communicate ideas and connect with audiences.</p>
            <span class="service-arrow">↗</span>
        </div>

        <div class="service-card reveal">
            <span class="service-number">02</span>
            <div class="service-icon">📹</div>
            <h3>Video Production</h3>
            <p>Professional video production for brands, businesses and creative projects.</p>
            <span class="service-arrow">↗</span>
        </div>

        <div class="service-card reveal">
            <span class="service-number">03</span>
            <div class="service-icon">📸</div>
            <h3>Photography</h3>
            <p>Capturing moments, products and stories through powerful visual compositions.</p>
            <span class="service-arrow">↗</span>
        </div>

        <div class="service-card reveal">
            <span class="service-number">04</span>
            <div class="service-icon">✂️</div>
            <h3>Video Editing</h3>
            <p>Turning raw footage into polished stories through editing, colour and sound.</p>
            <span class="service-arrow">↗</span>
        </div>

        <div class="service-card reveal">
            <span class="service-number">05</span>
            <div class="service-icon">💡</div>
            <h3>Creative Direction</h3>
            <p>Developing concepts, visual identities and creative approaches for projects.</p>
            <span class="service-arrow">↗</span>
        </div>

        <div class="service-card reveal">
            <span class="service-number">06</span>
            <div class="service-icon">📱</div>
            <h3>Social Media Content</h3>
            <p>Creating engaging visual content for digital platforms and online audiences.</p>
            <span class="service-arrow">↗</span>
        </div>

    </div>
</section>

<section class="contact-cta reveal">
    <p class="section-label">LET'S WORK TOGETHER</p>
    <h2>HAVE AN IDEA?<br><span>LET'S MAKE IT REAL.</span></h2>
    <a href="${pageContext.request.contextPath}/contact" class="btn-primary">GET IN TOUCH ↗</a>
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

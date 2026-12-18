```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us | FADED Production</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/script.js" defer></script>
</head>
<body>

<header class="navbar">
    <a href="${pageContext.request.contextPath}/home" class="logo">FADED<span>.</span></a>

    <button class="menu-toggle" id="menuToggle">☰</button>

    <nav class="nav-links" id="navLinks">
        <a href="${pageContext.request.contextPath}/home">Home</a>
        <a href="${pageContext.request.contextPath}/about" class="active">About</a>
        <a href="${pageContext.request.contextPath}/work">Work</a>
        <a href="${pageContext.request.contextPath}/services">Services</a>
        <a href="${pageContext.request.contextPath}/contact">Contact</a>
    </nav>

    <a href="${pageContext.request.contextPath}/contact" class="nav-button">LET'S TALK ↗</a>
</header>

<main>

    <section class="page-hero">
        <p class="eyebrow">WHO WE ARE</p>
        <h1>WE ARE <span>FADED.</span></h1>
        <p>
            A creative production house turning bold ideas
            into powerful visual experiences.
        </p>
    </section>

    <section class="about-section">
        <div class="about-content reveal">
            <p class="eyebrow">OUR STORY</p>
            <h2>CREATIVITY IS OUR <span>LANGUAGE.</span></h2>

            <p>
                FADED Production is built around the idea that
                every story deserves to be told differently.
                We bring creativity, technology and visual
                storytelling together to create meaningful work.
            </p>

            <p>
                From concept development to final production,
                our focus is on creating visuals that connect
                with people and leave a lasting impression.
            </p>
        </div>
    </section>

    <section class="about-values">
        <div class="value-card reveal">
            <span>01</span>
            <h3>OUR VISION</h3>
            <p>
                To create extraordinary visual experiences
                that inspire people and push creative boundaries.
            </p>
        </div>

        <div class="value-card reveal">
            <span>02</span>
            <h3>OUR MISSION</h3>
            <p>
                To transform ideas into impactful stories
                through creativity, collaboration and quality.
            </p>
        </div>

        <div class="value-card reveal">
            <span>03</span>
            <h3>OUR APPROACH</h3>
            <p>
                Every project begins with an idea.
                We develop it, shape it and bring it to life.
            </p>
        </div>
    </section>

    <section class="contact-cta reveal">
        <p class="eyebrow">HAVE A PROJECT IN MIND?</p>
        <h2>LET'S CREATE<br><span>SOMETHING GREAT.</span></h2>
        <a href="${pageContext.request.contextPath}/contact" class="primary-button">
            START A PROJECT ↗
        </a>
    </section>

</main>

<footer class="footer">
    <a href="${pageContext.request.contextPath}/home" class="logo">FADED<span>.</span></a>
    <p>© <span id="year"></span> FADED Production. All rights reserved.</p>
</footer>

</body>
</html>
```
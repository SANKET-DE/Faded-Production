
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>FADED — Independent Production House</title>

    <meta name="description" content="FADED is an independent creative production house. We create stories that move people.">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <meta name="robots" content="index, follow">
    <meta name="author" content="FADED Production">
    <meta name="theme-color" content="#090909">

    <meta property="og:type" content="website">
    <meta property="og:title" content="FADED Production | We Make Visions Real">
    <meta property="og:description" content="Independent creative production house creating cinematic films and visual stories.">
    <meta property="og:site_name" content="FADED Production">

</head>

<body>

<!-- NAVBAR -->

<header class="navbar">

    <a href="${pageContext.request.contextPath}/home" class="logo">
        FADED<span>.</span>
    </a>

    <button class="menu-toggle" id="menuToggle" aria-label="Toggle navigation">
        <span></span>
        <span></span>
    </button>

    <nav class="nav-links" id="navLinks">
        <a href="${pageContext.request.contextPath}/home" class="active">HOME</a>
        <a href="${pageContext.request.contextPath}/about">ABOUT</a>
        <a href="${pageContext.request.contextPath}/work">WORK</a>
        <a href="${pageContext.request.contextPath}/services">SERVICES</a>
        <a href="${pageContext.request.contextPath}/contact">CONTACT</a>
    </nav>

    <a href="${pageContext.request.contextPath}/contact" class="nav-contact">
        LET'S TALK <span>↗</span>
    </a>

</header>


<!-- HERO SECTION -->

<main>

    <section class="hero">

        <div class="hero-overlay"></div>

        <div class="hero-content">

            <div class="hero-tag reveal">
                <span class="status-dot"></span>
                INDEPENDENT CREATIVE PRODUCTION HOUSE
            </div>

            <h1 class="hero-title reveal">
                WE MAKE<br>
                <span>VISIONS</span><br>
                REAL<span class="orange-dot">.</span>
            </h1>

            <div class="hero-bottom">

                <div class="hero-description reveal">
                    <p>
                        We turn ideas into experiences.
                        Stories into emotions.
                        And moments into something unforgettable.
                    </p>

                    <a href="${pageContext.request.contextPath}/work" class="primary-btn">
                        EXPLORE OUR WORK
                        <span>↗</span>
                    </a>
                </div>

                <div class="hero-side-text">
                    <span>CREATIVITY WITHOUT LIMITS.</span>
                    <span>EST. FOR THE STORIES.</span>
                </div>

            </div>

        </div>

        <div class="scroll-indicator">
            <span></span>
            SCROLL TO EXPLORE
        </div>

        <div class="hero-index">
            01 / 05
        </div>

    </section>


    <!-- INTRO SECTION -->

    <section class="intro section-padding">

        <div class="section-label reveal">
            <span>01 — WHO WE ARE</span>
            <span>BEYOND THE ORDINARY</span>
        </div>

        <h2 class="intro-title reveal">
            NOT JUST MAKING<br>
            CONTENT. MAKING<br>
            <span>AN IMPACT.</span>
        </h2>

        <div class="intro-bottom">
            <p>
                FADED is a creative production house built around
                imagination, storytelling and visual expression.
                We believe every frame has a story worth telling.
            </p>

            <a href="${pageContext.request.contextPath}/about" class="text-link">
                MORE ABOUT US ↗
            </a>
        </div>

    </section>



    <!-- SHOWREEL -->
    <section class="showreel-section section-padding">

        <div class="section-label">
            <span>02 — THE FADED EXPERIENCE</span>
            <span>BEHIND THE FRAMES</span>
        </div>

        <div class="showreel-container">

            <div class="showreel-content">
                <span>FADED PRODUCTION — SHOWREEL</span>

                <h2>
                    A GLIMPSE<br>
                    INTO <span>FADED.</span>
                </h2>

                <p>
                    Every frame tells a story.
                    Every moment creates an experience.
                    Here's a glimpse of what we create.
                </p>

                <a href="${pageContext.request.contextPath}/work">
                    EXPLORE OUR WORK ↗
                </a>
            </div>

            <div class="showreel-video">
                <video autoplay muted loop playsinline preload="metadata"
                       poster="${pageContext.request.contextPath}/images/showreel-poster.webp">

                    <source src="${pageContext.request.contextPath}/videos/faded-showreel.mp4"
                            type="video/mp4">

                </video>
            </div>

        </div>

    </section>



    <!-- ARTISTS & COLLABORATIONS -->

    <section class="artists-section section-padding">

        <div class="section-label">
            <span>03 — OUR CREATIVE CONNECTIONS</span>
            <span>ARTISTS & COLLABORATIONS</span>
        </div>

        <div class="artists-heading">
            <h2>
                GOOD PEOPLE.<br>
                <span>GREAT STORIES.</span>
            </h2>

            <p>
                A creative journey shaped by the artists,
                performers and collaborators we've had
                the opportunity to work with.
            </p>
        </div>

        <div class="artists-grid">

            <div class="artist-item">SHREYA GHOSHAL <span>↗</span></div>
            <div class="artist-item">KAILASH KHER <span>↗</span></div>
            <div class="artist-item">HANUMANKIND <span>↗</span></div>
            <div class="artist-item">PIYUSH MISHRA <span>↗</span></div>
            <div class="artist-item">ANUV JAIN <span>↗</span></div>
            <div class="artist-item">PRATEEK KUHAD <span>↗</span></div>
            <div class="artist-item">NAALAYAK <span>↗</span></div>
            <div class="artist-item">TABA CHAKE <span>↗</span></div>
            <div class="artist-item">DOBOM DOJI COLLECTIVE <span>↗</span></div>
            <div class="artist-item">SALMAN ALI <span>↗</span></div>
            <div class="artist-item">NEHA DHUPIA <span>↗</span></div>
            <div class="artist-item">SEE IYAAZ <small>INTERNATIONAL</small> <span>↗</span></div>
            <div class="artist-item">G-EAZY <span>↗</span></div>
            <div class="artist-item">RITO RIBA <span>↗</span></div>

        </div>

    </section>

    <!-- CONTACT CTA -->

    <section class="contact-cta">

        <p>HAVE A STORY TO TELL?</p>

        <h2>LET'S MAKE<br>SOMETHING <span>MATTER.</span></h2>

        <a href="${pageContext.request.contextPath}/contact" class="primary-btn">
            START A PROJECT ↗
        </a>

    </section>

</main>


<!-- FOOTER -->

<footer class="footer">

    <a href="${pageContext.request.contextPath}/home" class="logo">
        FADED<span>.</span>
    </a>

    <p>MADE WITH INTENTION. BUILT ON IMAGINATION.</p>

    <div class="footer-bottom">
        <span>© <span id="year"></span> FADED PRODUCTION</span>
        <span>ALL RIGHTS RESERVED.</span>
        <a href="${pageContext.request.contextPath}/contact">GET IN TOUCH ↗</a>
    </div>

</footer>


<script src="${pageContext.request.contextPath}/js/script.js" defer></script>


</body>
</html>

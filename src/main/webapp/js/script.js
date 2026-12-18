
// MOBILE NAVIGATION

const menuToggle = document.getElementById("menuToggle");
const navLinks = document.getElementById("navLinks");

if (menuToggle && navLinks) {
    menuToggle.addEventListener("click", function() {
        navLinks.classList.toggle("open");
    });

    const links = navLinks.querySelectorAll("a");

    links.forEach(function(link) {
        link.addEventListener("click", function() {
            navLinks.classList.remove("open");
        });
    });
}

// CURRENT YEAR

const yearElement = document.getElementById("year");

if (yearElement) {
    yearElement.textContent = new Date().getFullYear();
}

// SCROLL REVEAL ANIMATION

if ("IntersectionObserver" in window) {

    const observer = new IntersectionObserver(function(entries) {

        entries.forEach(function(entry) {

            if (entry.isIntersecting) {
                entry.target.classList.add("visible");
                observer.unobserve(entry.target);
            }

        });

    }, {
        threshold: 0.15
    });

    const revealElements = document.querySelectorAll(".reveal");

    revealElements.forEach(function(element) {
        observer.observe(element);
    });

}

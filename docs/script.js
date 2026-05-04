// ============================================
// CineBook Showcase — JavaScript
// ============================================

// ===== Floating Particles =====
function createParticles() {
    const container = document.getElementById('particles');
    const count = 30;
    for (let i = 0; i < count; i++) {
        const p = document.createElement('div');
        p.className = 'particle';
        const size = Math.random() * 6 + 2;
        p.style.width = size + 'px';
        p.style.height = size + 'px';
        p.style.left = Math.random() * 100 + '%';
        p.style.animationDuration = (Math.random() * 20 + 15) + 's';
        p.style.animationDelay = (Math.random() * 20) + 's';
        container.appendChild(p);
    }
}
createParticles();

// ===== Navbar Scroll Effect =====
const navbar = document.getElementById('navbar');
window.addEventListener('scroll', () => {
    navbar.classList.toggle('scrolled', window.scrollY > 50);
});

// ===== Mobile Menu Toggle =====
const mobileToggle = document.getElementById('mobileToggle');
const navLinks = document.querySelector('.nav-links');
mobileToggle.addEventListener('click', () => {
    navLinks.classList.toggle('open');
});
// Close on link click
navLinks.querySelectorAll('.nav-link').forEach(link => {
    link.addEventListener('click', () => navLinks.classList.remove('open'));
});

// ===== Scroll Animations (Intersection Observer) =====
const animObserver = new IntersectionObserver((entries) => {
    entries.forEach((entry, index) => {
        if (entry.isIntersecting) {
            // Stagger the animation
            setTimeout(() => {
                entry.target.classList.add('visible');
            }, index * 80);
            animObserver.unobserve(entry.target);
        }
    });
}, { threshold: 0.1, rootMargin: '0px 0px -40px 0px' });

document.querySelectorAll('.animate-on-scroll').forEach(el => animObserver.observe(el));

// ===== Screenshot Tabs =====
const tabBtns = document.querySelectorAll('.tab-btn');
const screenshots = document.querySelectorAll('.screenshot-img');

tabBtns.forEach(btn => {
    btn.addEventListener('click', () => {
        const tabIndex = btn.dataset.tab;
        tabBtns.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        screenshots.forEach(img => {
            img.classList.remove('active');
            if (img.dataset.index === tabIndex) {
                img.classList.add('active');
            }
        });
    });
});

// ===== Smooth scroll for anchor links =====
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            e.preventDefault();
            target.scrollIntoView({ behavior: 'smooth', block: 'start' });
        }
    });
});

// ===== Stagger animation for grid cards =====
const staggerGroups = ['.features-grid', '.tech-grid', '.arch-grid', '.aim-grid', '.db-tables'];
staggerGroups.forEach(groupSel => {
    const group = document.querySelector(groupSel);
    if (!group) return;
    const cards = group.querySelectorAll('.glass-card');
    const groupObserver = new IntersectionObserver((entries) => {
        if (entries[0].isIntersecting) {
            cards.forEach((card, i) => {
                setTimeout(() => card.classList.add('visible'), i * 100);
            });
            groupObserver.unobserve(group);
        }
    }, { threshold: 0.1 });
    groupObserver.observe(group);
});

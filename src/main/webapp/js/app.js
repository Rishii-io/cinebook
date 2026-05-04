// CineBook - Main JavaScript
// ===== Theme =====
function toggleTheme() {
    const html = document.documentElement;
    const next = html.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
    html.setAttribute('data-theme', next);
    localStorage.setItem('theme', next);
    document.querySelectorAll('.theme-toggle i').forEach(icon => {
        icon.className = next === 'dark' ? 'fas fa-moon' : 'fas fa-sun';
    });
}
(function () {
    const saved = localStorage.getItem('theme') || 'dark';
    document.documentElement.setAttribute('data-theme', saved);
    // Sync icon after DOM loads
    document.addEventListener('DOMContentLoaded', () => {
        document.querySelectorAll('.theme-toggle i').forEach(icon => {
            icon.className = saved === 'dark' ? 'fas fa-moon' : 'fas fa-sun';
        });
    });
})();

// ===== Toggle password visibility =====
function togglePassword(inputId) {
    const input = document.getElementById(inputId);
    const btn = input ? input.closest('.password-wrapper').querySelector('.toggle-password i') : null;
    if (!input) return;
    if (input.type === 'password') {
        input.type = 'text';
        if (btn) btn.className = 'fas fa-eye-slash';
    } else {
        input.type = 'password';
        if (btn) btn.className = 'fas fa-eye';
    }
}

// ===== Intersection Observer for card animations =====
// Only animate cards that explicitly have the animate-fadeInUp class
const observer = new IntersectionObserver((entries) => {
    entries.forEach((entry, index) => {
        if (entry.isIntersecting) {
            const el = entry.target;
            el.style.animationDelay = (index * 0.08) + 's';
            el.style.opacity = '1';
            el.classList.add('animate-fadeInUp');
            observer.unobserve(el);
        }
    });
}, { threshold: 0.05 });

document.addEventListener('DOMContentLoaded', () => {
    // Only target cards that have the animate-fadeInUp class (scroll-animated sections)
    // Wishlist/booking-history cards without this class won't be affected
    document.querySelectorAll('.animate-fadeInUp').forEach(el => {
        el.style.opacity = '0';
        observer.observe(el);
    });
});

// ===== Auto-dismiss alerts =====
document.querySelectorAll('.alert').forEach(alert => {
    setTimeout(() => {
        alert.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
        alert.style.opacity = '0';
        alert.style.transform = 'translateY(-10px)';
        setTimeout(() => alert.remove(), 500);
    }, 5000);
});

// ===== Hero Slider with CSS class toggle (no display:none flash) =====
(function () {
    const slides = document.querySelectorAll('.hero-slide');
    if (slides.length <= 1) return;

    let current = 0;
    slides.forEach((s, i) => {
        s.classList.toggle('active', i === 0);
    });

    setInterval(() => {
        slides[current].classList.remove('active');
        current = (current + 1) % slides.length;
        slides[current].classList.add('active');
    }, 5000);
})();

// ===== YouTube Trailer Modal =====
function openTrailer(youtubeUrl) {
    if (!youtubeUrl || youtubeUrl.trim() === '') {
        alert('Trailer not available for this movie.');
        return;
    }
    // Convert watch URL to embed URL
    let embedUrl = youtubeUrl;
    const watchMatch = youtubeUrl.match(/(?:youtube\.com\/watch\?v=|youtu\.be\/)([A-Za-z0-9_-]{11})/);
    if (watchMatch) {
        embedUrl = 'https://www.youtube.com/embed/' + watchMatch[1] + '?autoplay=1&rel=0';
    } else if (youtubeUrl.includes('youtube.com/embed/')) {
        embedUrl = youtubeUrl + (youtubeUrl.includes('?') ? '&' : '?') + 'autoplay=1';
    }

    let modal = document.getElementById('trailerModal');
    if (!modal) {
        modal = document.createElement('div');
        modal.id = 'trailerModal';
        modal.style.cssText = 'display:none;position:fixed;inset:0;background:rgba(0,0,0,0.85);z-index:2000;align-items:center;justify-content:center;';
        modal.innerHTML = `
            <div style="position:relative;width:90%;max-width:860px;background:#0f0f1a;border-radius:16px;overflow:hidden;box-shadow:0 0 60px rgba(124,58,237,0.5);">
                <button onclick="closeTrailer()" style="position:absolute;top:12px;right:16px;background:rgba(255,255,255,0.1);border:none;color:#fff;font-size:1.4rem;cursor:pointer;z-index:10;width:36px;height:36px;border-radius:50%;display:flex;align-items:center;justify-content:center;">&times;</button>
                <div style="position:relative;padding-top:56.25%;">
                    <iframe id="trailerIframe" style="position:absolute;top:0;left:0;width:100%;height:100%;border:none;" allow="autoplay;fullscreen"></iframe>
                </div>
            </div>`;
        document.body.appendChild(modal);
        modal.addEventListener('click', function (e) { if (e.target === modal) closeTrailer(); });
    }
    document.getElementById('trailerIframe').src = embedUrl;
    modal.style.display = 'flex';
    document.body.style.overflow = 'hidden';
}

function closeTrailer() {
    const modal = document.getElementById('trailerModal');
    if (modal) {
        document.getElementById('trailerIframe').src = '';
        modal.style.display = 'none';
        document.body.style.overflow = '';
    }
}

document.addEventListener('keydown', e => {
    if (e.key === 'Escape') {
        closeTrailer();
        // Also close dropdown on Escape
        document.querySelectorAll('.nav-dropdown.open').forEach(d => d.classList.remove('open'));
    }
});

// ===== Click-based Dropdown =====
function toggleDropdown(e) {
    e.stopPropagation();
    const dropdown = e.currentTarget.closest('.nav-dropdown');
    dropdown.classList.toggle('open');
}

// Close dropdown when clicking outside
document.addEventListener('click', function (e) {
    document.querySelectorAll('.nav-dropdown.open').forEach(dropdown => {
        if (!dropdown.contains(e.target)) {
            dropdown.classList.remove('open');
        }
    });
});

console.log('🎬 CineBook loaded');

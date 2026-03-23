<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - CineBook</title>
    <meta name="description" content="Learn about CineBook - your ultimate destination for booking movie tickets online.">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <nav class="navbar"><div class="nav-container">
        <a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/movies" class="nav-link">Movies</a>
            <c:if test="${not empty sessionScope.userId}">
                <a href="${pageContext.request.contextPath}/user/profile" class="nav-link"><i class="fas fa-user-circle"></i></a>
            </c:if>
            <c:if test="${empty sessionScope.userId}">
                <a href="${pageContext.request.contextPath}/login" class="btn btn-outline btn-sm">Login</a>
            </c:if>
            <button class="theme-toggle" onclick="toggleTheme()"><i class="fas fa-moon"></i></button>
        </div>
    </div></nav>

    <!-- Hero Banner -->
    <div class="page-banner">
        <div class="page-banner-overlay"></div>
        <div class="page-banner-content">
            <h1><i class="fas fa-heart"></i> About CineBook</h1>
            <p>Your ultimate destination for booking movie tickets online</p>
        </div>
    </div>

    <!-- Mission Section -->
    <section class="section">
        <div class="container">
            <div class="about-grid">
                <div class="about-card glass-card animate-fadeInUp">
                    <div class="about-icon"><i class="fas fa-bullseye"></i></div>
                    <h3>Our Mission</h3>
                    <p>To revolutionize the movie ticket booking experience by providing a seamless, fast, and enjoyable platform that connects moviegoers with their favorite films and theatres.</p>
                </div>
                <div class="about-card glass-card animate-fadeInUp">
                    <div class="about-icon"><i class="fas fa-eye"></i></div>
                    <h3>Our Vision</h3>
                    <p>To be the most trusted and innovative movie booking platform, making cinema accessible to everyone with cutting-edge technology and unmatched user experience.</p>
                </div>
                <div class="about-card glass-card animate-fadeInUp">
                    <div class="about-icon"><i class="fas fa-gem"></i></div>
                    <h3>Our Values</h3>
                    <p>We believe in transparency, innovation, and putting our customers first. Every feature we build is designed to enhance your movie-going experience.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="section section-dark">
        <div class="container">
            <h2 class="section-title" style="text-align:center;">CineBook in Numbers</h2>
            <div class="about-stats">
                <div class="about-stat">
                    <span class="about-stat-num">10K+</span>
                    <span class="about-stat-label">Happy Users</span>
                </div>
                <div class="about-stat">
                    <span class="about-stat-num">500+</span>
                    <span class="about-stat-label">Movies Listed</span>
                </div>
                <div class="about-stat">
                    <span class="about-stat-num">50+</span>
                    <span class="about-stat-label">Partner Theatres</span>
                </div>
                <div class="about-stat">
                    <span class="about-stat-num">1M+</span>
                    <span class="about-stat-label">Tickets Booked</span>
                </div>
            </div>
        </div>
    </section>

    <!-- Why Choose Us -->
    <section class="section">
        <div class="container">
            <h2 class="section-title" style="text-align:center;">Why Choose CineBook?</h2>
            <div class="features-grid">
                <div class="feature-card glass-card animate-fadeInUp">
                    <i class="fas fa-bolt"></i>
                    <h4>Lightning Fast</h4>
                    <p>Book tickets in under 30 seconds with our streamlined booking flow.</p>
                </div>
                <div class="feature-card glass-card animate-fadeInUp">
                    <i class="fas fa-shield-alt"></i>
                    <h4>Secure Payments</h4>
                    <p>Your transactions are protected with industry-leading security standards.</p>
                </div>
                <div class="feature-card glass-card animate-fadeInUp">
                    <i class="fas fa-qrcode"></i>
                    <h4>QR Tickets</h4>
                    <p>Get instant QR code tickets - no need to print or wait in queues.</p>
                </div>
                <div class="feature-card glass-card animate-fadeInUp">
                    <i class="fas fa-tags"></i>
                    <h4>Best Deals</h4>
                    <p>Exclusive coupons and offers to make your movie experience affordable.</p>
                </div>
                <div class="feature-card glass-card animate-fadeInUp">
                    <i class="fas fa-couch"></i>
                    <h4>Seat Selection</h4>
                    <p>Choose your perfect seat with our interactive seat map.</p>
                </div>
                <div class="feature-card glass-card animate-fadeInUp">
                    <i class="fas fa-bell"></i>
                    <h4>Notifications</h4>
                    <p>Stay updated on new releases, offers, and booking confirmations.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-grid">
                <div class="footer-col">
                    <div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div>
                    <p>Your ultimate destination for booking movie tickets online.</p>
                </div>
                <div class="footer-col">
                    <h4>Quick Links</h4>
                    <a href="${pageContext.request.contextPath}/movies">Movies</a>
                    <a href="${pageContext.request.contextPath}/user/booking-history">My Bookings</a>
                    <a href="${pageContext.request.contextPath}/user/profile">Profile</a>
                </div>
                <div class="footer-col">
                    <h4>Help</h4>
                    <a href="${pageContext.request.contextPath}/about">About Us</a>
                    <a href="${pageContext.request.contextPath}/contact">Contact</a>
                    <a href="${pageContext.request.contextPath}/terms">Terms & Conditions</a>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2026 CineBook. All rights reserved.</p>
            </div>
        </div>
    </footer>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - CineBook</title>
    <meta name="description" content="Get in touch with CineBook. We're here to help with your movie booking queries.">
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
            <h1><i class="fas fa-envelope"></i> Contact Us</h1>
            <p>We'd love to hear from you. Get in touch with our team.</p>
        </div>
    </div>

    <section class="section">
        <div class="container">
            <div class="contact-layout">
                <!-- Contact Form -->
                <div class="contact-form-card glass-card animate-fadeInUp">
                    <h3><i class="fas fa-paper-plane"></i> Send us a Message</h3>
                    <form class="contact-form" onsubmit="event.preventDefault(); this.querySelector('.btn-primary').innerHTML='<i class=\'fas fa-check\'></i> Message Sent!'; this.querySelector('.btn-primary').style.background='var(--success)'; setTimeout(()=>{this.reset(); this.querySelector('.btn-primary').innerHTML='<i class=\'fas fa-paper-plane\'></i> Send Message'; this.querySelector('.btn-primary').style.background='';}, 3000);">
                        <div class="form-row">
                            <div class="form-group">
                                <label>Your Name *</label>
                                <input type="text" class="form-input" placeholder="John Doe" required>
                            </div>
                            <div class="form-group">
                                <label>Email Address *</label>
                                <input type="email" class="form-input" placeholder="john@example.com" required>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Subject *</label>
                            <input type="text" class="form-input" placeholder="How can we help?" required>
                        </div>
                        <div class="form-group">
                            <label>Message *</label>
                            <textarea class="form-input" rows="5" placeholder="Tell us more about your query..." required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary btn-lg btn-block"><i class="fas fa-paper-plane"></i> Send Message</button>
                    </form>
                </div>

                <!-- Contact Info -->
                <div class="contact-info-side">
                    <div class="contact-info-card glass-card animate-fadeInUp">
                        <div class="contact-info-icon"><i class="fas fa-map-marker-alt"></i></div>
                        <h4>Our Office</h4>
                        <p>123 Cinema Street, Film City<br>Mumbai, Maharashtra 400001<br>India</p>
                    </div>
                    <div class="contact-info-card glass-card animate-fadeInUp">
                        <div class="contact-info-icon"><i class="fas fa-phone-alt"></i></div>
                        <h4>Phone</h4>
                        <p>+91 98765 43210<br>Mon - Sat, 9AM - 9PM IST</p>
                    </div>
                    <div class="contact-info-card glass-card animate-fadeInUp">
                        <div class="contact-info-icon"><i class="fas fa-envelope"></i></div>
                        <h4>Email</h4>
                        <p>support@cinebook.com<br>help@cinebook.com</p>
                    </div>
                    <div class="contact-info-card glass-card animate-fadeInUp">
                        <div class="contact-info-icon"><i class="fas fa-share-alt"></i></div>
                        <h4>Social Media</h4>
                        <div class="social-links">
                            <a href="#" class="social-link"><i class="fab fa-facebook-f"></i></a>
                            <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
                            <a href="#" class="social-link"><i class="fab fa-instagram"></i></a>
                            <a href="#" class="social-link"><i class="fab fa-youtube"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- FAQ Section -->
    <section class="section section-dark">
        <div class="container">
            <h2 class="section-title" style="text-align:center;">Frequently Asked Questions</h2>
            <div class="faq-grid">
                <div class="faq-card glass-card animate-fadeInUp">
                    <h4><i class="fas fa-question-circle"></i> How do I book a ticket?</h4>
                    <p>Simply browse movies, select a show time, choose your seats, and complete the payment. You'll receive a QR code ticket instantly.</p>
                </div>
                <div class="faq-card glass-card animate-fadeInUp">
                    <h4><i class="fas fa-question-circle"></i> Can I cancel my booking?</h4>
                    <p>Yes, you can cancel your booking up to 2 hours before the show time. Refunds are processed within 5-7 business days.</p>
                </div>
                <div class="faq-card glass-card animate-fadeInUp">
                    <h4><i class="fas fa-question-circle"></i> How do I use a coupon?</h4>
                    <p>During checkout, enter the coupon code in the discount section. The discount will be applied to your booking total automatically.</p>
                </div>
                <div class="faq-card glass-card animate-fadeInUp">
                    <h4><i class="fas fa-question-circle"></i> Is my payment secure?</h4>
                    <p>Absolutely! We use industry-standard encryption and secure payment gateways to protect your financial information.</p>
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

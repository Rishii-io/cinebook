<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Terms & Conditions - CineBook</title>
    <meta name="description" content="CineBook terms and conditions, privacy policy, and booking guidelines.">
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
            <h1><i class="fas fa-file-contract"></i> Terms & Conditions</h1>
            <p>Please read these terms carefully before using our services</p>
        </div>
    </div>

    <section class="section">
        <div class="container">
            <div class="terms-container">
                <p class="terms-updated"><i class="fas fa-calendar-alt"></i> Last Updated: March 2026</p>

                <div class="terms-section glass-card animate-fadeInUp">
                    <h3><i class="fas fa-gavel"></i> 1. General Terms</h3>
                    <p>By accessing and using CineBook ("the Platform"), you agree to be bound by these Terms and Conditions. If you disagree with any part of these terms, you may not access the service.</p>
                    <ul>
                        <li>You must be at least 13 years old to use this platform.</li>
                        <li>You are responsible for maintaining the confidentiality of your account credentials.</li>
                        <li>You agree not to use the platform for any unlawful purpose.</li>
                        <li>CineBook reserves the right to modify these terms at any time.</li>
                    </ul>
                </div>

                <div class="terms-section glass-card animate-fadeInUp">
                    <h3><i class="fas fa-ticket-alt"></i> 2. Booking Policy</h3>
                    <p>When booking tickets through CineBook, the following terms apply:</p>
                    <ul>
                        <li>All bookings are subject to availability of seats at the time of confirmation.</li>
                        <li>Ticket prices are set by the respective theatres and may vary based on show time, date, and seat type.</li>
                        <li>A booking confirmation with a QR code will be sent to your registered email upon successful payment.</li>
                        <li>Please arrive at the theatre at least 15 minutes before the show time.</li>
                        <li>CineBook is not responsible for any changes in show timings made by the theatre.</li>
                    </ul>
                </div>

                <div class="terms-section glass-card animate-fadeInUp">
                    <h3><i class="fas fa-undo-alt"></i> 3. Cancellation & Refund Policy</h3>
                    <p>We understand plans change. Here's our cancellation policy:</p>
                    <ul>
                        <li>Cancellations made more than 4 hours before show time: Full refund minus convenience fee.</li>
                        <li>Cancellations made 2-4 hours before show time: 75% refund.</li>
                        <li>Cancellations made less than 2 hours before show time: No refund.</li>
                        <li>Refunds are processed within 5-7 business days to the original payment method.</li>
                        <li>In case of show cancellation by the theatre, full refunds will be automatically processed.</li>
                    </ul>
                </div>

                <div class="terms-section glass-card animate-fadeInUp">
                    <h3><i class="fas fa-credit-card"></i> 4. Payment Terms</h3>
                    <p>Payment processing on CineBook:</p>
                    <ul>
                        <li>We accept payments via UPI, Credit/Debit Cards, Net Banking, and Digital Wallets.</li>
                        <li>All payment transactions are processed through secure, encrypted payment gateways.</li>
                        <li>CineBook does not store your credit/debit card details on our servers.</li>
                        <li>A convenience fee may be charged on each transaction.</li>
                        <li>Coupon codes and discounts are subject to their individual terms and validity periods.</li>
                    </ul>
                </div>

                <div class="terms-section glass-card animate-fadeInUp">
                    <h3><i class="fas fa-user-shield"></i> 5. Privacy Policy</h3>
                    <p>Your privacy is important to us:</p>
                    <ul>
                        <li>We collect personal information (name, email, phone) necessary for providing our services.</li>
                        <li>Your data is encrypted and stored securely on our servers.</li>
                        <li>We do not sell or share your personal information with third parties for marketing purposes.</li>
                        <li>We may send you booking confirmations, updates, and promotional offers via email.</li>
                        <li>You can opt out of promotional emails at any time from your profile settings.</li>
                        <li>We use cookies to improve your browsing experience and analyze usage patterns.</li>
                    </ul>
                </div>

                <div class="terms-section glass-card animate-fadeInUp">
                    <h3><i class="fas fa-ban"></i> 6. Prohibited Activities</h3>
                    <p>Users are prohibited from:</p>
                    <ul>
                        <li>Creating multiple accounts for the purpose of abusing promotional offers.</li>
                        <li>Using automated bots for booking tickets in bulk.</li>
                        <li>Reselling tickets at inflated prices.</li>
                        <li>Attempting to hack, exploit, or compromise the platform's security.</li>
                        <li>Posting fake reviews or ratings.</li>
                    </ul>
                </div>

                <div class="terms-section glass-card animate-fadeInUp">
                    <h3><i class="fas fa-envelope-open-text"></i> 7. Contact</h3>
                    <p>If you have any questions about these Terms & Conditions, please contact us:</p>
                    <ul>
                        <li>Email: <a href="mailto:support@cinebook.com">support@cinebook.com</a></li>
                        <li>Phone: +91 98765 43210</li>
                        <li>Visit our <a href="${pageContext.request.contextPath}/contact">Contact Page</a> for more options.</li>
                    </ul>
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

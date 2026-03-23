<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Confirmed - CineBook</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <nav class="navbar"><div class="nav-container">
        <a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a>
    </div></nav>
    <div class="container confirmation-page">
        <div class="confirmation-card glass-card animate-fadeIn">
            <div class="confirmation-check"><i class="fas fa-check-circle"></i></div>
            <h1>Booking Confirmed!</h1>
            <p class="booking-code">Booking Code: <strong>${booking.bookingCode}</strong></p>
            <div class="ticket-card">
                <div class="ticket-header">
                    <img src="${booking.moviePoster}" alt="${booking.movieTitle}" class="ticket-poster" referrerpolicy="no-referrer"
                         onerror="this.onerror=null;this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'80\' height=\'120\'%3E%3Crect fill=\'%231a1a2e\' width=\'80\' height=\'120\'/%3E%3Ctext x=\'50%25\' y=\'50%25\' fill=\'%236b6b80\' text-anchor=\'middle\' dy=\'.3em\' font-size=\'20\'%3E🎬%3C/text%3E%3C/svg%3E'">
                    <div class="ticket-info">
                        <h2>${booking.movieTitle}</h2>
                        <p><i class="fas fa-building"></i> ${booking.theatreName}</p>
                        <p><i class="fas fa-calendar"></i> ${booking.showDate}</p>
                        <p><i class="fas fa-clock"></i> ${booking.showTime}</p>
                        <p><i class="fas fa-couch"></i> Seats: <strong>${seatLabels}</strong></p>
                    </div>
                </div>
                <div class="ticket-divider"></div>
                <div class="ticket-footer">
                    <div class="ticket-amount">
                        <span>Total Paid</span>
                        <strong>₹${booking.totalAmount}</strong>
                    </div>
                    <div class="ticket-qr">
                        <img src="${qrUrl}" alt="QR Code" class="qr-image">
                        <small>Scan at theatre</small>
                    </div>
                </div>
            </div>
            <div class="confirmation-actions">
                <a href="${pageContext.request.contextPath}/user/booking-history" class="btn btn-primary"><i class="fas fa-ticket-alt"></i> View All Bookings</a>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-outline"><i class="fas fa-home"></i> Go Home</a>
            </div>
        </div>
    </div>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>

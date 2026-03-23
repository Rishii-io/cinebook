<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking History - CineBook</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <nav class="navbar"><div class="nav-container">
        <a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a>
        <div class="nav-links"><a href="${pageContext.request.contextPath}/user/profile" class="nav-link"><i class="fas fa-user"></i></a>
        <button class="theme-toggle" onclick="toggleTheme()"><i class="fas fa-moon"></i></button></div>
    </div></nav>
    <div class="container">
        <div class="page-header"><h1><i class="fas fa-ticket-alt"></i> My Bookings</h1></div>
        <c:choose>
            <c:when test="${not empty bookings}">
                <div class="bookings-list">
                    <c:forEach var="b" items="${bookings}">
                        <div class="booking-card glass-card">
                            <div class="booking-poster"><img src="${b.moviePoster}" alt="${b.movieTitle}" referrerpolicy="no-referrer"
                                 onerror="this.onerror=null;this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'70\' height=\'100\'%3E%3Crect fill=\'%231a1a2e\' width=\'70\' height=\'100\'/%3E%3Ctext x=\'50%25\' y=\'50%25\' fill=\'%236b6b80\' text-anchor=\'middle\' dy=\'.3em\' font-size=\'20\'%3E🎬%3C/text%3E%3C/svg%3E'"></div>
                            <div class="booking-details">
                                <h3>${b.movieTitle}</h3>
                                <p><i class="fas fa-building"></i> ${b.theatreName}</p>
                                <p><i class="fas fa-calendar"></i> ${b.showDate} <i class="fas fa-clock"></i> ${b.showTime}</p>
                                <p><i class="fas fa-couch"></i> ${b.totalSeats} seats</p>
                                <p><i class="fas fa-tag"></i> ₹${b.totalAmount}</p>
                            </div>
                            <div class="booking-status">
                                <span class="status-badge status-${b.status.toLowerCase()}">${b.status}</span>
                                <span class="booking-code">${b.bookingCode}</span>
                                <a href="${pageContext.request.contextPath}/user/booking-confirm?id=${b.bookingId}" class="btn btn-outline btn-sm"><i class="fas fa-eye"></i> View</a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state"><i class="fas fa-ticket-alt"></i><h3>No bookings yet</h3><p>Start by exploring movies!</p>
                    <a href="${pageContext.request.contextPath}/movies" class="btn btn-primary">Browse Movies</a></div>
            </c:otherwise>
        </c:choose>
    </div>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>

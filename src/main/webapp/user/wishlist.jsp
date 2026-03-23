<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Wishlist - CineBook</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body>
    <nav class="navbar"><div class="nav-container"><a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a><div class="nav-links"><a href="${pageContext.request.contextPath}/user/profile" class="nav-link"><i class="fas fa-user"></i></a><button class="theme-toggle" onclick="toggleTheme()"><i class="fas fa-moon"></i></button></div></div></nav>
    <div class="container"><div class="page-header"><h1><i class="fas fa-heart"></i> My Wishlist</h1></div>
        <c:choose>
            <c:when test="${not empty wishlistMovies}">
                <div class="movie-grid">
                    <c:forEach var="m" items="${wishlistMovies}">
                        <div class="movie-card glass-card"><div class="movie-poster"><img src="${pageContext.request.contextPath}/image-proxy?url=${m.posterUrl}" alt="${m.title}" loading="lazy"
                             onerror="this.onerror=null;this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'220\' height=\'330\'%3E%3Crect fill=\'%231a1a2e\' width=\'220\' height=\'330\'/%3E%3Ctext x=\'50%25\' y=\'50%25\' fill=\'%236b6b80\' text-anchor=\'middle\' dy=\'.3em\' font-size=\'40\'%3E🎬%3C/text%3E%3C/svg%3E'"><div class="movie-overlay"><a href="${pageContext.request.contextPath}/movie?id=${m.movieId}" class="btn btn-primary">Book Now</a></div><div class="movie-rating"><i class="fas fa-star"></i> ${m.rating}</div></div><div class="movie-info"><h3 class="movie-title">${m.title}</h3><div class="movie-meta"><span>${m.genre}</span></div></div></div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise><div class="empty-state"><i class="fas fa-heart"></i><h3>Wishlist is empty</h3><a href="${pageContext.request.contextPath}/movies" class="btn btn-primary">Browse Movies</a></div></c:otherwise>
        </c:choose>
    </div>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body></html>

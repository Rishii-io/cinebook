<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${movie.title} - CineBook</title>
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
            <button class="theme-toggle" onclick="toggleTheme()"><i class="fas fa-moon"></i></button>
        </div>
    </div></nav>

    <!-- Movie Banner -->
    <div class="movie-banner" style="background-image: url('${pageContext.request.contextPath}/image-proxy?url=${movie.bannerUrl}')">
        <div class="banner-overlay">
            <div class="container movie-detail-header">
                <div class="movie-detail-poster">
                    <img src="${pageContext.request.contextPath}/image-proxy?url=${movie.posterUrl}" alt="${movie.title}"
                         onerror="this.onerror=null;this.style.background='linear-gradient(135deg,#1a1a2e,#2a1a4e)';this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'220\' height=\'330\'%3E%3Crect fill=\'%231a1a2e\' width=\'220\' height=\'330\'/%3E%3Ctext x=\'50%25\' y=\'50%25\' fill=\'%236b6b80\' text-anchor=\'middle\' dy=\'.3em\' font-size=\'60\'%3E🎬%3C/text%3E%3C/svg%3E'">
                </div>
                <div class="movie-detail-info">
                    <h1>${movie.title}</h1>
                    <div class="movie-detail-meta">
                        <span class="rating-badge"><i class="fas fa-star"></i> ${movie.rating} <small>(${movie.totalRatings} ratings)</small></span>
                        <span class="meta-pill"><i class="fas fa-clock"></i> ${movie.formattedDuration}</span>
                        <span class="meta-pill"><i class="fas fa-language"></i> ${movie.language}</span>
                        <span class="meta-pill"><i class="fas fa-film"></i> ${movie.genre}</span>
                        <span class="meta-pill"><i class="fas fa-calendar"></i> ${movie.releaseDate}</span>
                    </div>
                    <p class="movie-description">${movie.description}</p>
                    <div class="movie-cast">
                        <strong><i class="fas fa-users"></i> Cast:</strong> ${movie.castInfo}
                    </div>
                    <div class="movie-cast">
                        <strong><i class="fas fa-video"></i> Director:</strong> ${movie.director}
                    </div>
                    <div class="movie-detail-actions">
                        <a href="#shows" class="btn btn-primary btn-lg"><i class="fas fa-ticket-alt"></i> Book Tickets</a>
                        <c:if test="${not empty movie.trailerUrl}">
                            <button type="button" class="btn btn-outline btn-lg" onclick="openTrailer('${movie.trailerUrl}')">
                                <i class="fas fa-play-circle"></i> Watch Trailer
                            </button>
                        </c:if>
                        <c:if test="${not empty sessionScope.userId}">
                            <button class="btn ${inWishlist ? 'btn-danger' : 'btn-outline'}" onclick="toggleWishlist(${movie.movieId})" id="wishlistBtn">
                                <i class="fas fa-heart"></i> ${inWishlist ? 'In Wishlist' : 'Add to Wishlist'}
                            </button>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Shows Section -->
    <section class="section" id="shows">
        <div class="container">
            <h2 class="section-title"><i class="fas fa-calendar-alt"></i> Available Shows</h2>
            <c:choose>
                <c:when test="${not empty showsByTheatre}">
                    <c:forEach var="entry" items="${showsByTheatre}">
                        <div class="theatre-card glass-card">
                            <div class="theatre-header">
                                <h3><i class="fas fa-building"></i> ${entry.key}</h3>
                                <span class="theatre-city"><i class="fas fa-map-marker-alt"></i> ${entry.value[0].theatreCity}</span>
                            </div>
                            <div class="show-times">
                                <c:forEach var="show" items="${entry.value}">
                                    <a href="${pageContext.request.contextPath}/user/seats?showId=${show.showId}" class="show-time-btn ${show.availableSeats < 20 ? 'filling-fast' : ''}">
                                        <span class="show-time">${show.formattedTime}</span>
                                        <span class="show-price">₹${show.basePrice}</span>
                                        <span class="show-seats ${show.availableSeats < 20 ? 'low' : ''}">${show.availableSeats} seats</span>
                                    </a>
                                </c:forEach>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="empty-state"><i class="fas fa-calendar-times"></i><h3>No shows available</h3><p>Check back later for available shows.</p></div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- Reviews Section -->
    <section class="section section-dark">
        <div class="container">
            <h2 class="section-title"><i class="fas fa-star"></i> Reviews & Ratings</h2>
            <c:if test="${not empty sessionScope.userId}">
                <div class="review-form glass-card">
                    <h3>Write a Review</h3>
                    <form action="${pageContext.request.contextPath}/user/review" method="post">
                        <input type="hidden" name="movieId" value="${movie.movieId}">
                        <div class="star-rating-input">
                            <c:forEach var="i" begin="1" end="5">
                                <input type="radio" name="rating" value="${i}" id="star${i}" ${i == 5 ? 'checked' : ''}>
                                <label for="star${i}"><i class="fas fa-star"></i></label>
                            </c:forEach>
                        </div>
                        <textarea name="comment" placeholder="Share your thoughts about this movie..." class="form-input" rows="3"></textarea>
                        <button type="submit" class="btn btn-primary"><i class="fas fa-paper-plane"></i> Submit Review</button>
                    </form>
                </div>
            </c:if>
            <div class="reviews-list">
                <c:forEach var="review" items="${reviews}">
                    <div class="review-card glass-card">
                        <div class="review-header">
                            <div class="review-user"><i class="fas fa-user-circle"></i> <strong>${review.userName}</strong></div>
                            <div class="review-rating">${review.starDisplay}</div>
                        </div>
                        <p class="review-comment">${review.comment}</p>
                        <span class="review-date"><fmt:formatDate value="${review.createdAt}" pattern="dd MMM yyyy"/></span>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <footer class="footer"><div class="container"><p>&copy; 2026 CineBook. All rights reserved.</p></div></footer>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        function toggleWishlist(movieId) {
            fetch('${pageContext.request.contextPath}/user/wishlist', {
                method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'action=toggle&movieId=' + movieId
            }).then(r => r.json()).then(d => {
                const btn = document.getElementById('wishlistBtn');
                if (d.action === 'added') { btn.className = 'btn btn-danger'; btn.innerHTML = '<i class="fas fa-heart"></i> In Wishlist'; }
                else { btn.className = 'btn btn-outline'; btn.innerHTML = '<i class="fas fa-heart"></i> Add to Wishlist'; }
            });
        }
    </script>
</body>
</html>

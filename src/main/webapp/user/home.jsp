<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineBook - Book Movie Tickets Online</title>
    <meta name="description" content="Book movie tickets online with CineBook. Browse trending movies, select seats, and enjoy the cinema experience.">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a>
            <div class="nav-search">
                <form action="${pageContext.request.contextPath}/movies" method="get" class="search-form">
                    <i class="fas fa-search"></i>
                    <input type="text" name="search" placeholder="Search movies, genres, cast..." class="search-input" id="searchInput">
                </form>
            </div>
            <div class="nav-links">
                <a href="${pageContext.request.contextPath}/movies" class="nav-link">Movies</a>
                <c:choose>
                    <c:when test="${not empty sessionScope.userId}">
                        <a href="${pageContext.request.contextPath}/user/wishlist" class="nav-link"><i class="fas fa-heart"></i></a>
                        <a href="${pageContext.request.contextPath}/user/notifications" class="nav-link"><i class="fas fa-bell"></i></a>
                        <div class="nav-dropdown" id="userDropdown">
                            <button class="nav-user-btn" onclick="toggleDropdown(event)"><i class="fas fa-user-circle"></i> ${sessionScope.userName}</button>
                            <div class="dropdown-menu">
                                <a href="${pageContext.request.contextPath}/user/profile"><i class="fas fa-user"></i> Profile</a>
                                <a href="${pageContext.request.contextPath}/user/booking-history"><i class="fas fa-ticket-alt"></i> Bookings</a>
                                <a href="${pageContext.request.contextPath}/user/wishlist"><i class="fas fa-heart"></i> Wishlist</a>
                                <hr>
                                <a href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login" class="btn btn-outline btn-sm">Login</a>
                        <a href="${pageContext.request.contextPath}/register" class="btn btn-primary btn-sm">Sign Up</a>
                    </c:otherwise>
                </c:choose>
                <button class="theme-toggle" onclick="toggleTheme()" id="themeToggle"><i class="fas fa-moon"></i></button>
            </div>
        </div>
    </nav>

    <section class="hero">
        <div class="hero-slider">
            <c:forEach var="movie" items="${trendingMovies}" begin="0" end="2" varStatus="st">
                <div class="hero-slide ${st.first ? 'active' : ''}" style="background-image: url('${pageContext.request.contextPath}/image-proxy?url=${not empty movie.bannerUrl ? movie.bannerUrl : movie.posterUrl}')"
                     onerror="this.style.backgroundImage='none'">
                    <div class="hero-overlay"></div>
                    <div class="hero-content">
                        <span class="hero-badge">🔥 Trending</span>
                        <h1 class="hero-title">${movie.title}</h1>
                        <div class="hero-meta">
                            <span><i class="fas fa-star"></i> ${movie.rating}</span>
                            <span><i class="fas fa-clock"></i> ${movie.formattedDuration}</span>
                            <span><i class="fas fa-language"></i> ${movie.language}</span>
                            <span><i class="fas fa-film"></i> ${movie.genre}</span>
                        </div>
                        <p class="hero-desc">${movie.description}</p>
                        <div class="hero-actions">
                            <a href="${pageContext.request.contextPath}/movie?id=${movie.movieId}" class="btn btn-primary btn-lg"><i class="fas fa-ticket-alt"></i> Book Now</a>
                            <button type="button" class="btn btn-outline btn-lg" onclick="openTrailer('${movie.trailerUrl}')">
                                <i class="fas fa-play"></i> Trailer
                            </button>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </section>

    <!-- Categories -->
    <section class="section">
        <div class="container">
            <h2 class="section-title">Browse by Category</h2>
            <div class="category-grid">
                <c:forEach var="cat" items="${categories}">
                    <a href="${pageContext.request.contextPath}/movies?category=${cat.categoryId}" class="category-card glass-card">
                        <span class="category-icon">${cat.icon}</span>
                        <span class="category-name">${cat.name}</span>
                    </a>
                </c:forEach>
            </div>
        </div>
    </section>

    <!-- Trending Movies -->
    <section class="section">
        <div class="container">
            <div class="section-header">
                <h2 class="section-title">🔥 Trending Now</h2>
                <a href="${pageContext.request.contextPath}/movies?sort=rating_desc" class="btn btn-outline btn-sm">View All</a>
            </div>
            <div class="movie-grid">
                <c:forEach var="movie" items="${trendingMovies}">
                    <div class="movie-card glass-card animate-fadeInUp">
                        <div class="movie-poster">
                            <img src="${pageContext.request.contextPath}/image-proxy?url=${movie.posterUrl}" alt="${movie.title}" loading="lazy"
                                 onerror="this.onerror=null;this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'220\' height=\'330\'%3E%3Crect fill=\'%231a1a2e\' width=\'220\' height=\'330\'/%3E%3Ctext x=\'50%25\' y=\'50%25\' fill=\'%236b6b80\' text-anchor=\'middle\' dy=\'.3em\' font-size=\'40\'%3E🎬%3C/text%3E%3C/svg%3E'">
                            <div class="movie-overlay">
                                <a href="${pageContext.request.contextPath}/movie?id=${movie.movieId}" class="btn btn-primary">Book Now</a>
                            </div>
                            <div class="movie-rating"><i class="fas fa-star"></i> ${movie.rating}</div>
                            <c:if test="${movie.trending}"><span class="movie-badge trending">Trending</span></c:if>
                        </div>
                        <div class="movie-info">
                            <h3 class="movie-title">${movie.title}</h3>
                            <div class="movie-meta">
                                <span>${movie.genre}</span>
                                <span>${movie.formattedDuration}</span>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <!-- All Movies -->
    <section class="section section-dark">
        <div class="container">
            <div class="section-header">
                <h2 class="section-title">🎬 All Movies</h2>
                <a href="${pageContext.request.contextPath}/movies" class="btn btn-outline btn-sm">Browse All</a>
            </div>
            <div class="movie-grid">
                <c:forEach var="movie" items="${allMovies}" begin="0" end="7">
                    <div class="movie-card glass-card animate-fadeInUp">
                        <div class="movie-poster">
                            <img src="${pageContext.request.contextPath}/image-proxy?url=${movie.posterUrl}" alt="${movie.title}" loading="lazy"
                                 onerror="this.onerror=null;this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'220\' height=\'330\'%3E%3Crect fill=\'%231a1a2e\' width=\'220\' height=\'330\'/%3E%3Ctext x=\'50%25\' y=\'50%25\' fill=\'%236b6b80\' text-anchor=\'middle\' dy=\'.3em\' font-size=\'40\'%3E🎬%3C/text%3E%3C/svg%3E'">
                            <div class="movie-overlay">
                                <a href="${pageContext.request.contextPath}/movie?id=${movie.movieId}" class="btn btn-primary">Book Now</a>
                            </div>
                            <div class="movie-rating"><i class="fas fa-star"></i> ${movie.rating}</div>
                        </div>
                        <div class="movie-info">
                            <h3 class="movie-title">${movie.title}</h3>
                            <div class="movie-meta">
                                <span>${movie.genre}</span>
                                <span>${movie.language}</span>
                            </div>
                        </div>
                    </div>
                </c:forEach>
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

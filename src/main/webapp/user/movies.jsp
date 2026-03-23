<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movies - CineBook</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <nav class="navbar"><div class="nav-container">
        <a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a>
        <div class="nav-search">
            <form action="${pageContext.request.contextPath}/movies" method="get" class="search-form">
                <i class="fas fa-search"></i>
                <input type="text" name="search" placeholder="Search movies..." class="search-input" value="${search}">
            </form>
        </div>
        <div class="nav-links">
            <c:if test="${not empty sessionScope.userId}">
                <a href="${pageContext.request.contextPath}/user/profile" class="nav-link"><i class="fas fa-user-circle"></i></a>
            </c:if>
            <button class="theme-toggle" onclick="toggleTheme()"><i class="fas fa-moon"></i></button>
        </div>
    </div></nav>

    <div class="container movies-page">
        <div class="page-header"><h1><i class="fas fa-film"></i> Movies</h1><span class="result-count">${totalMovies} movies found</span></div>

        <!-- Filters -->
        <div class="filters-bar glass-card">
            <form action="${pageContext.request.contextPath}/movies" method="get" class="filter-form">
                <select name="genre" class="filter-select" onchange="this.form.submit()">
                    <option value="">All Genres</option>
                    <c:forEach var="g" items="${genres}"><option value="${g}" ${selectedGenre == g ? 'selected' : ''}>${g}</option></c:forEach>
                </select>
                <select name="language" class="filter-select" onchange="this.form.submit()">
                    <option value="">All Languages</option>
                    <c:forEach var="l" items="${languages}"><option value="${l}" ${selectedLanguage == l ? 'selected' : ''}>${l}</option></c:forEach>
                </select>
                <select name="sort" class="filter-select" onchange="this.form.submit()">
                    <option value="">Sort By</option>
                    <option value="rating_desc" ${selectedSort == 'rating_desc' ? 'selected' : ''}>Rating: High to Low</option>
                    <option value="rating_asc" ${selectedSort == 'rating_asc' ? 'selected' : ''}>Rating: Low to High</option>
                    <option value="name_asc" ${selectedSort == 'name_asc' ? 'selected' : ''}>Name: A-Z</option>
                    <option value="newest" ${selectedSort == 'newest' ? 'selected' : ''}>Newest First</option>
                </select>
            </form>
        </div>

        <!-- Movie Grid -->
        <div class="movie-grid">
            <c:forEach var="movie" items="${movies}">
                <div class="movie-card glass-card animate-fadeInUp">
                    <div class="movie-poster">
                        <img src="${pageContext.request.contextPath}/image-proxy?url=${movie.posterUrl}" alt="${movie.title}" loading="lazy"
                             onerror="this.onerror=null;this.src='data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 width=%27220%27 height=%27330%27%3E%3Crect fill=%27%231a1a2e%27 width=%27220%27 height=%27330%27/%3E%3Ctext x=%2750%25%27 y=%2750%25%27 fill=%27%236b6b80%27 text-anchor=%27middle%27 dy=%27.3em%27 font-size=%2740%27%3E🎬%3C/text%3E%3C/svg%3E'">
                        <div class="movie-overlay"><a href="${pageContext.request.contextPath}/movie?id=${movie.movieId}" class="btn btn-primary">Book Now</a></div>
                        <div class="movie-rating"><i class="fas fa-star"></i> ${movie.rating}</div>
                    </div>
                    <div class="movie-info">
                        <h3 class="movie-title">${movie.title}</h3>
                        <div class="movie-meta"><span>${movie.genre}</span><span>${movie.language}</span></div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <!-- Pagination -->
        <c:if test="${totalPages > 1}">
            <div class="pagination">
                <c:if test="${currentPage > 1}"><a href="?page=${currentPage-1}&genre=${selectedGenre}&language=${selectedLanguage}&sort=${selectedSort}&search=${search}" class="page-btn"><i class="fas fa-chevron-left"></i></a></c:if>
                <c:forEach var="i" begin="1" end="${totalPages}">
                    <a href="?page=${i}&genre=${selectedGenre}&language=${selectedLanguage}&sort=${selectedSort}&search=${search}" class="page-btn ${i == currentPage ? 'active' : ''}">${i}</a>
                </c:forEach>
                <c:if test="${currentPage < totalPages}"><a href="?page=${currentPage+1}&genre=${selectedGenre}&language=${selectedLanguage}&sort=${selectedSort}&search=${search}" class="page-btn"><i class="fas fa-chevron-right"></i></a></c:if>
            </div>
        </c:if>
    </div>
    <footer class="footer"><div class="container"><p>&copy; 2026 CineBook.</p></div></footer>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>

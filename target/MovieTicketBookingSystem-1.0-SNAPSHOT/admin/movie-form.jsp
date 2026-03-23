<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>${not empty movie ? 'Edit' : 'Add'} Movie - CineBook Admin</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body class="admin-body">
    <aside class="admin-sidebar">
        <div class="sidebar-header"><div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div></div>
        <nav class="sidebar-nav">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/movies" class="sidebar-link active"><i class="fas fa-film"></i> Movies</a>
            <a href="${pageContext.request.contextPath}/admin/shows" class="sidebar-link"><i class="fas fa-calendar"></i> Shows</a>
            <a href="${pageContext.request.contextPath}/admin/users" class="sidebar-link"><i class="fas fa-users"></i> Users</a>
            <a href="${pageContext.request.contextPath}/admin/coupons" class="sidebar-link"><i class="fas fa-tags"></i> Coupons</a>
        </nav>
        <div class="sidebar-footer"><a href="${pageContext.request.contextPath}/admin/logout" class="sidebar-link logout"><i class="fas fa-sign-out-alt"></i> Logout</a></div>
    </aside>
    <main class="admin-main">
        <div class="admin-header"><h1><i class="fas fa-film"></i> ${not empty movie ? 'Edit' : 'Add'} Movie</h1></div>
        <div class="form-card glass-card">
            <form action="${pageContext.request.contextPath}/admin/movies" method="post" class="admin-form">
                <c:if test="${not empty movie}"><input type="hidden" name="movieId" value="${movie.movieId}"></c:if>
                <div class="form-row">
                    <div class="form-group"><label>Title *</label><input type="text" name="title" value="${movie.title}" required class="form-input"></div>
                    <div class="form-group"><label>Language</label><input type="text" name="language" value="${movie.language}" class="form-input"></div>
                </div>
                <div class="form-group"><label>Description</label><textarea name="description" class="form-input" rows="3">${movie.description}</textarea></div>
                <div class="form-row">
                    <div class="form-group"><label>Genre</label><input type="text" name="genre" value="${movie.genre}" class="form-input" placeholder="Action, Drama"></div>
                    <div class="form-group"><label>Duration (mins)</label><input type="number" name="duration" value="${movie.durationMinutes}" class="form-input"></div>
                </div>
                <div class="form-row">
                    <div class="form-group"><label>Release Date</label><input type="date" name="releaseDate" value="${movie.releaseDate}" class="form-input"></div>
                    <div class="form-group"><label>Category</label><select name="categoryId" class="form-input"><c:forEach var="cat" items="${categories}"><option value="${cat.categoryId}" ${movie.categoryId == cat.categoryId ? 'selected' : ''}>${cat.name}</option></c:forEach></select></div>
                </div>
                <div class="form-group"><label>Poster URL</label><input type="url" name="posterUrl" value="${movie.posterUrl}" class="form-input" id="posterInput" oninput="previewImage('posterInput','posterPreview')"><div class="url-preview" id="posterPreview"><c:if test="${not empty movie.posterUrl}"><img src="${pageContext.request.contextPath}/image-proxy?url=${movie.posterUrl}" alt="Poster preview"></c:if></div></div>
                <div class="form-group"><label>Banner URL</label><input type="url" name="bannerUrl" value="${movie.bannerUrl}" class="form-input" id="bannerInput" oninput="previewImage('bannerInput','bannerPreview')"><div class="url-preview" id="bannerPreview" style="max-width:400px"><c:if test="${not empty movie.bannerUrl}"><img src="${pageContext.request.contextPath}/image-proxy?url=${movie.bannerUrl}" alt="Banner preview"></c:if></div></div>
                <div class="form-group"><label>Trailer URL</label><input type="url" name="trailerUrl" value="${movie.trailerUrl}" class="form-input" placeholder="https://www.youtube.com/watch?v=... or https://youtu.be/..."></div>
                <div class="form-row">
                    <div class="form-group"><label>Cast</label><input type="text" name="castInfo" value="${movie.castInfo}" class="form-input"></div>
                    <div class="form-group"><label>Director</label><input type="text" name="director" value="${movie.director}" class="form-input"></div>
                </div>
                <div class="form-row">
                    <div class="form-group"><label>Price Multiplier</label><input type="number" name="priceMultiplier" value="${not empty movie.priceMultiplier ? movie.priceMultiplier : '1.0'}" step="0.1" class="form-input"></div>
                    <div class="form-group"><label class="checkbox-label"><input type="checkbox" name="isTrending" ${movie.trending ? 'checked' : ''}> Trending</label></div>
                </div>
                <div class="form-actions"><button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Save Movie</button><a href="${pageContext.request.contextPath}/admin/movies" class="btn btn-outline">Cancel</a></div>
            </form>
        </div>
    </main>
</body>
<script>
let previewTimer;
function previewImage(inputId, previewId) {
    clearTimeout(previewTimer);
    previewTimer = setTimeout(() => {
        const url = document.getElementById(inputId).value.trim();
        const preview = document.getElementById(previewId);
        if (url && (url.startsWith('http://') || url.startsWith('https://'))) {
            preview.innerHTML = '<img src="${pageContext.request.contextPath}/image-proxy?url=' + encodeURIComponent(url) + '" alt="Preview" onerror="this.parentElement.innerHTML=\'<span style=color:var(--danger);font-size:0.8rem>❌ Image failed to load</span>\'">';
        } else {
            preview.innerHTML = '';
        }
    }, 600);
}
</script>
</html>

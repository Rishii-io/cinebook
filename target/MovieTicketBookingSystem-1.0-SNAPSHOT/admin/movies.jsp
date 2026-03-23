<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Manage Movies - CineBook Admin</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body class="admin-body">
    <aside class="admin-sidebar">
        <div class="sidebar-header"><div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div></div>
        <nav class="sidebar-nav">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/movies" class="sidebar-link active"><i class="fas fa-film"></i> Movies</a>
            <a href="${pageContext.request.contextPath}/admin/shows" class="sidebar-link"><i class="fas fa-calendar"></i> Shows</a>
            <a href="${pageContext.request.contextPath}/admin/bookings" class="sidebar-link"><i class="fas fa-ticket-alt"></i> Bookings</a>
            <a href="${pageContext.request.contextPath}/admin/users" class="sidebar-link"><i class="fas fa-users"></i> Users</a>
            <a href="${pageContext.request.contextPath}/admin/coupons" class="sidebar-link"><i class="fas fa-tags"></i> Coupons</a>
            <a href="${pageContext.request.contextPath}/admin/reviews" class="sidebar-link"><i class="fas fa-star"></i> Reviews</a>
        </nav>
        <div class="sidebar-footer"><a href="${pageContext.request.contextPath}/admin/logout" class="sidebar-link logout"><i class="fas fa-sign-out-alt"></i> Logout</a></div>
    </aside>
    <main class="admin-main">
        <div class="admin-header"><h1><i class="fas fa-film"></i> Movies</h1><a href="${pageContext.request.contextPath}/admin/movie-form" class="btn btn-primary"><i class="fas fa-plus"></i> Add Movie</a></div>
        <c:if test="${param.msg == 'saved'}"><div class="alert alert-success"><i class="fas fa-check"></i> Movie saved!</div></c:if>
        <c:if test="${param.msg == 'deleted'}"><div class="alert alert-success"><i class="fas fa-check"></i> Movie deleted!</div></c:if>
        <div class="table-responsive glass-card"><table class="admin-table">
            <thead><tr><th>Poster</th><th>Title</th><th>Genre</th><th>Language</th><th>Rating</th><th>Trending</th><th>Actions</th></tr></thead>
            <tbody>
                <c:forEach var="m" items="${movies}">
                    <tr><td><img src="${pageContext.request.contextPath}/image-proxy?url=${m.posterUrl}" class="table-poster" alt="${m.title}"></td><td>${m.title}</td><td>${m.genre}</td><td>${m.language}</td><td><i class="fas fa-star" style="color:#ffb800"></i> ${m.rating}</td><td>${m.trending ? '🔥' : '-'}</td><td class="actions"><a href="${pageContext.request.contextPath}/admin/movie-form?id=${m.movieId}" class="btn btn-outline btn-sm"><i class="fas fa-edit"></i></a> <a href="${pageContext.request.contextPath}/admin/movie-delete?id=${m.movieId}" class="btn btn-danger btn-sm" onclick="return confirm('Delete?')"><i class="fas fa-trash"></i></a></td></tr>
                </c:forEach>
            </tbody>
        </table></div>
    </main>
</body></html>

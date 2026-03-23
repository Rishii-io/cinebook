<%@ page contentType="text/html;charset=UTF-8" %><%@ taglib prefix="c" uri="jakarta.tags.core" %><%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html><html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Reviews - Admin</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body class="admin-body">
    <aside class="admin-sidebar"><div class="sidebar-header"><div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div></div><nav class="sidebar-nav"><a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link"><i class="fas fa-tachometer-alt"></i> Dashboard</a><a href="${pageContext.request.contextPath}/admin/reviews" class="sidebar-link active"><i class="fas fa-star"></i> Reviews</a></nav><div class="sidebar-footer"><a href="${pageContext.request.contextPath}/admin/logout" class="sidebar-link logout"><i class="fas fa-sign-out-alt"></i> Logout</a></div></aside>
    <main class="admin-main">
        <div class="admin-header"><h1><i class="fas fa-star"></i> Reviews</h1></div>
        <div class="table-responsive glass-card"><table class="admin-table"><thead><tr><th>User</th><th>Movie</th><th>Rating</th><th>Comment</th><th>Date</th><th>Actions</th></tr></thead><tbody>
            <c:forEach var="r" items="${reviews}"><tr><td>${r.userName}</td><td>${r.movieTitle}</td><td>${r.starDisplay}</td><td>${r.comment}</td><td><fmt:formatDate value="${r.createdAt}" pattern="dd MMM yyyy"/></td><td><a href="${pageContext.request.contextPath}/admin/review-delete?id=${r.reviewId}&movieId=${r.movieId}" class="btn btn-danger btn-sm" onclick="return confirm('Delete?')"><i class="fas fa-trash"></i></a></td></tr></c:forEach>
        </tbody></table></div>
    </main>
</body></html>

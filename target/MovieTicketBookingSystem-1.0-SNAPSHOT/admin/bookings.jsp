<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html><html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Bookings - Admin</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body class="admin-body">
    <aside class="admin-sidebar"><div class="sidebar-header"><div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div></div><nav class="sidebar-nav"><a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link"><i class="fas fa-tachometer-alt"></i> Dashboard</a><a href="${pageContext.request.contextPath}/admin/movies" class="sidebar-link"><i class="fas fa-film"></i> Movies</a><a href="${pageContext.request.contextPath}/admin/shows" class="sidebar-link"><i class="fas fa-calendar"></i> Shows</a><a href="${pageContext.request.contextPath}/admin/bookings" class="sidebar-link active"><i class="fas fa-ticket-alt"></i> Bookings</a><a href="${pageContext.request.contextPath}/admin/users" class="sidebar-link"><i class="fas fa-users"></i> Users</a><a href="${pageContext.request.contextPath}/admin/coupons" class="sidebar-link"><i class="fas fa-tags"></i> Coupons</a><a href="${pageContext.request.contextPath}/admin/reviews" class="sidebar-link"><i class="fas fa-star"></i> Reviews</a></nav><div class="sidebar-footer"><a href="${pageContext.request.contextPath}/admin/logout" class="sidebar-link logout"><i class="fas fa-sign-out-alt"></i> Logout</a></div></aside>
    <main class="admin-main">
        <div class="admin-header"><h1><i class="fas fa-ticket-alt"></i> Bookings</h1></div>
        <div class="filters-bar glass-card">
            <form action="${pageContext.request.contextPath}/admin/bookings" method="get" class="filter-form">
                <input type="text" name="user" placeholder="Filter by user..." class="form-input" value="${param.user}">
                <input type="text" name="movie" placeholder="Filter by movie..." class="form-input" value="${param.movie}">
                <select name="status" class="filter-select" onchange="this.form.submit()"><option value="">All Statuses</option><option value="CONFIRMED" ${param.status == 'CONFIRMED' ? 'selected' : ''}>Confirmed</option><option value="CANCELLED" ${param.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option><option value="COMPLETED" ${param.status == 'COMPLETED' ? 'selected' : ''}>Completed</option></select>
                <button type="submit" class="btn btn-outline btn-sm"><i class="fas fa-filter"></i> Filter</button>
            </form>
        </div>
        <div class="table-responsive glass-card"><table class="admin-table">
            <thead><tr><th>Code</th><th>User</th><th>Movie</th><th>Theatre</th><th>Date</th><th>Seats</th><th>Amount</th><th>Status</th></tr></thead>
            <tbody><c:forEach var="b" items="${bookings}"><tr><td>${b.bookingCode}</td><td>${b.userName}</td><td>${b.movieTitle}</td><td>${b.theatreName}</td><td>${b.showDate}</td><td>${b.totalSeats}</td><td>₹${b.totalAmount}</td><td><span class="status-badge status-${b.status.toLowerCase()}">${b.status}</span></td></tr></c:forEach></tbody>
        </table></div>
    </main>
</body></html>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - CineBook</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body class="admin-body">
    <!-- Admin Sidebar -->
    <aside class="admin-sidebar">
        <div class="sidebar-header"><div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div><small>Admin Panel</small></div>
        <nav class="sidebar-nav">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link active"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/movies" class="sidebar-link"><i class="fas fa-film"></i> Movies</a>
            <a href="${pageContext.request.contextPath}/admin/shows" class="sidebar-link"><i class="fas fa-calendar"></i> Shows</a>
            <a href="${pageContext.request.contextPath}/admin/bookings" class="sidebar-link"><i class="fas fa-ticket-alt"></i> Bookings</a>
            <a href="${pageContext.request.contextPath}/admin/users" class="sidebar-link"><i class="fas fa-users"></i> Users</a>
            <a href="${pageContext.request.contextPath}/admin/coupons" class="sidebar-link"><i class="fas fa-tags"></i> Coupons</a>
            <a href="${pageContext.request.contextPath}/admin/reviews" class="sidebar-link"><i class="fas fa-star"></i> Reviews</a>
        </nav>
        <div class="sidebar-footer">
            <div class="admin-info"><i class="fas fa-user-shield"></i> ${sessionScope.adminName}</div>
            <a href="${pageContext.request.contextPath}/admin/logout" class="sidebar-link logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </div>
    </aside>

    <!-- Main Content -->
    <main class="admin-main">
        <div class="admin-header"><h1>Dashboard</h1></div>

        <!-- Stats Cards -->
        <div class="stats-grid">
            <div class="stat-card glass-card"><div class="stat-icon users"><i class="fas fa-users"></i></div><div class="stat-content"><h3>${totalUsers}</h3><p>Total Users</p></div></div>
            <div class="stat-card glass-card"><div class="stat-icon movies"><i class="fas fa-film"></i></div><div class="stat-content"><h3>${totalMovies}</h3><p>Total Movies</p></div></div>
            <div class="stat-card glass-card"><div class="stat-icon bookings"><i class="fas fa-ticket-alt"></i></div><div class="stat-content"><h3>${totalBookings}</h3><p>Total Bookings</p></div></div>
            <div class="stat-card glass-card"><div class="stat-icon revenue"><i class="fas fa-rupee-sign"></i></div><div class="stat-content"><h3><fmt:formatNumber value="${totalRevenue}" type="currency" currencySymbol="₹"/></h3><p>Revenue</p></div></div>
        </div>

        <!-- Charts Row -->
        <div class="charts-grid">
            <div class="chart-card glass-card">
                <h3><i class="fas fa-chart-bar"></i> Most Booked Movies</h3>
                <canvas id="bookingsChart" height="250"></canvas>
            </div>
            <div class="chart-card glass-card">
                <h3><i class="fas fa-chart-pie"></i> Revenue by Movie</h3>
                <canvas id="revenueChart" height="250"></canvas>
            </div>
        </div>

        <!-- Top Rated & Recent Bookings -->
        <div class="admin-grid-2">
            <div class="glass-card">
                <h3><i class="fas fa-star"></i> Top Rated Movies</h3>
                <div class="table-responsive"><table class="admin-table">
                    <thead><tr><th>Movie</th><th>Rating</th></tr></thead>
                    <tbody>
                        <c:forEach var="m" items="${topRated}"><tr><td>${m.title}</td><td><i class="fas fa-star" style="color:#ffb800"></i> ${m.rating}</td></tr></c:forEach>
                    </tbody>
                </table></div>
            </div>
            <div class="glass-card">
                <h3><i class="fas fa-clock"></i> Recent Bookings</h3>
                <div class="table-responsive"><table class="admin-table">
                    <thead><tr><th>Code</th><th>Movie</th><th>Amount</th><th>Status</th></tr></thead>
                    <tbody>
                        <c:forEach var="b" items="${recentBookings}"><tr><td>${b.bookingCode}</td><td>${b.movieTitle}</td><td>₹${b.totalAmount}</td><td><span class="status-badge status-${b.status.toLowerCase()}">${b.status}</span></td></tr></c:forEach>
                    </tbody>
                </table></div>
            </div>
        </div>
    </main>

    <script>
        // Bookings Chart
        new Chart(document.getElementById('bookingsChart'), {
            type: 'bar',
            data: { labels: ${chartLabels}, datasets: [{ label: 'Bookings', data: ${chartData}, backgroundColor: ['#7c3aed','#06b6d4','#10b981','#f59e0b','#ef4444'], borderRadius: 8 }] },
            options: { responsive: true, plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true, grid: { color: 'rgba(255,255,255,0.05)' } }, x: { grid: { display: false } } } }
        });
        // Revenue Chart
        new Chart(document.getElementById('revenueChart'), {
            type: 'doughnut',
            data: { labels: ${revChartLabels}, datasets: [{ data: ${revChartData}, backgroundColor: ['#7c3aed','#06b6d4','#10b981','#f59e0b','#ef4444'] }] },
            options: { responsive: true, plugins: { legend: { position: 'bottom' } } }
        });
    </script>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html><html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>${not empty show ? 'Edit' : 'Add'} Show</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body class="admin-body">
    <aside class="admin-sidebar"><div class="sidebar-header"><div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div></div><nav class="sidebar-nav"><a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-link"><i class="fas fa-tachometer-alt"></i> Dashboard</a><a href="${pageContext.request.contextPath}/admin/shows" class="sidebar-link active"><i class="fas fa-calendar"></i> Shows</a></nav></aside>
    <main class="admin-main">
        <div class="admin-header"><h1>${not empty show ? 'Edit' : 'Add'} Show</h1></div>
        <div class="form-card glass-card">
            <form action="${pageContext.request.contextPath}/admin/shows" method="post" class="admin-form">
                <c:if test="${not empty show}"><input type="hidden" name="showId" value="${show.showId}"></c:if>
                <div class="form-group"><label>Movie</label><select name="movieId" class="form-input" required><c:forEach var="m" items="${movies}"><option value="${m.movieId}" ${show.movieId == m.movieId ? 'selected' : ''}>${m.title}</option></c:forEach></select></div>
                <div class="form-group"><label>Theatre</label><select name="theatreId" class="form-input" required><c:forEach var="t" items="${theatres}"><option value="${t.theatreId}" ${show.theatreId == t.theatreId ? 'selected' : ''}>${t.name} - ${t.city}</option></c:forEach></select></div>
                <div class="form-row">
                    <div class="form-group"><label>Date</label><input type="date" name="showDate" value="${show.showDate}" class="form-input" required></div>
                    <div class="form-group"><label>Time</label><input type="time" name="showTime" value="${show.showTime}" class="form-input" required></div>
                </div>
                <div class="form-row">
                    <div class="form-group"><label>Base Price (₹)</label><input type="number" name="basePrice" value="${show.basePrice}" step="0.01" class="form-input" required></div>
                    <div class="form-group"><label>Available Seats</label><input type="number" name="availableSeats" value="${show.availableSeats}" class="form-input" required></div>
                </div>
                <div class="form-actions"><button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Save</button><a href="${pageContext.request.contextPath}/admin/shows" class="btn btn-outline">Cancel</a></div>
            </form>
        </div>
    </main>
</body></html>

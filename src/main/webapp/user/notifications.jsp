<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Notifications - CineBook</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body>
    <nav class="navbar"><div class="nav-container"><a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a></div></nav>
    <div class="container"><div class="page-header"><h1><i class="fas fa-bell"></i> Notifications</h1>
        <form action="${pageContext.request.contextPath}/user/notifications" method="post" style="display:inline;"><input type="hidden" name="action" value="markAllRead"><button type="submit" class="btn btn-outline btn-sm">Mark All Read</button></form>
    </div>
    <div class="notifications-list">
        <c:forEach var="n" items="${notifications}">
            <div class="notification-card glass-card ${n.read ? 'read' : 'unread'}">
                <div class="notif-icon">${n.icon}</div>
                <div class="notif-content"><h4>${n.title}</h4><p>${n.message}</p><small><fmt:formatDate value="${n.createdAt}" pattern="dd MMM yyyy, hh:mm a"/></small></div>
                <c:if test="${!n.read}"><form action="${pageContext.request.contextPath}/user/notifications" method="post"><input type="hidden" name="action" value="markRead"><input type="hidden" name="notifId" value="${n.notificationId}"><button type="submit" class="btn btn-sm btn-outline">Read</button></form></c:if>
            </div>
        </c:forEach>
        <c:if test="${empty notifications}"><div class="empty-state"><i class="fas fa-bell-slash"></i><h3>No notifications</h3></div></c:if>
    </div></div>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body></html>

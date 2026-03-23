<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Edit Profile - CineBook</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body>
    <nav class="navbar"><div class="nav-container"><a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a></div></nav>
    <div class="container"><div class="auth-card glass-card" style="max-width:500px;margin:40px auto;">
        <h2><i class="fas fa-edit"></i> Edit Profile</h2>
        <form action="${pageContext.request.contextPath}/user/profile" method="post" class="auth-form">
            <input type="hidden" name="action" value="update">
            <div class="form-group"><label>Full Name</label><input type="text" name="fullName" value="${user.fullName}" class="form-input" required></div>
            <div class="form-group"><label>Phone</label><input type="tel" name="phone" value="${user.phone}" class="form-input"></div>
            <div class="form-group"><label>Email</label><input type="email" value="${user.email}" class="form-input" disabled></div>
            <button type="submit" class="btn btn-primary btn-block">Save Changes</button>
            <a href="${pageContext.request.contextPath}/user/profile" class="btn btn-outline btn-block">Cancel</a>
        </form>
    </div></div>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body></html>

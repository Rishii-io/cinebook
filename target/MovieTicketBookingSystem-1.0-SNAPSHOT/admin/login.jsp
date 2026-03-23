<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Admin Login - CineBook</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body class="auth-page admin-auth">
    <div class="auth-container">
        <div class="auth-card glass-card animate-fadeIn">
            <div class="auth-header"><div class="logo"><i class="fas fa-shield-alt"></i><span>Admin Panel</span></div><h2>Admin Login</h2></div>
            <c:if test="${not empty error}"><div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> ${error}</div></c:if>
            <form action="${pageContext.request.contextPath}/admin/login" method="post" class="auth-form">
                <div class="form-group"><label><i class="fas fa-envelope"></i> Email</label><input type="email" name="email" required class="form-input"></div>
                <div class="form-group"><label><i class="fas fa-lock"></i> Password</label><input type="password" name="password" required class="form-input"></div>
                <button type="submit" class="btn btn-primary btn-block"><span>Sign In</span><i class="fas fa-arrow-right"></i></button>
            </form>
            <div class="auth-footer"><a href="${pageContext.request.contextPath}/login"><i class="fas fa-arrow-left"></i> Back to User Login</a></div>
        </div>
    </div>
</body></html>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Forgot Password - CineBook</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body class="auth-page"><div class="auth-container"><div class="auth-card glass-card animate-fadeIn">
    <div class="auth-header"><div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div><h2>Forgot Password</h2><p>Enter your email to receive a reset OTP</p></div>
    <form action="${pageContext.request.contextPath}/forgot-password" method="post" class="auth-form">
        <div class="form-group"><label><i class="fas fa-envelope"></i> Email</label><input type="email" name="email" required class="form-input" placeholder="Enter your registered email"></div>
        <button type="submit" class="btn btn-primary btn-block"><span>Send OTP</span><i class="fas fa-paper-plane"></i></button>
    </form>
    <div class="auth-footer"><a href="${pageContext.request.contextPath}/login"><i class="fas fa-arrow-left"></i> Back to Login</a></div>
</div></div></body></html>

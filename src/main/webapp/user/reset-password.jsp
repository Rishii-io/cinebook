<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Reset Password - CineBook</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body class="auth-page"><div class="auth-container"><div class="auth-card glass-card animate-fadeIn">
    <div class="auth-header"><div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div><h2>Reset Password</h2><p>Enter your new password</p></div>
    <form action="${pageContext.request.contextPath}/reset-password" method="post" class="auth-form">
        <div class="form-group"><label><i class="fas fa-lock"></i> New Password</label><input type="password" name="password" required class="form-input" placeholder="Min 6 characters" minlength="6"></div>
        <div class="form-group"><label><i class="fas fa-lock"></i> Confirm Password</label><input type="password" name="confirmPassword" required class="form-input" placeholder="Re-enter password"></div>
        <button type="submit" class="btn btn-primary btn-block"><span>Reset Password</span><i class="fas fa-check"></i></button>
    </form>
</div></div></body></html>

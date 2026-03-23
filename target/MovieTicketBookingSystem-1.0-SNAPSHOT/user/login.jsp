<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineBook - Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="auth-page">
    <div class="auth-container">
        <div class="auth-card glass-card animate-fadeIn">
            <div class="auth-header">
                <div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div>
                <h2>Welcome Back</h2>
                <p>Sign in to book your favorite movies</p>
            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-danger animate-shake"><i class="fas fa-exclamation-circle"></i> ${error}</div>
            </c:if>
            <c:if test="${param.msg == 'loggedout'}">
                <div class="alert alert-success"><i class="fas fa-check-circle"></i> Logged out successfully</div>
            </c:if>
            <c:if test="${param.msg == 'verified'}">
                <div class="alert alert-success"><i class="fas fa-check-circle"></i> Email verified! You can now login.</div>
            </c:if>
            <c:if test="${param.msg == 'passwordreset'}">
                <div class="alert alert-success"><i class="fas fa-check-circle"></i> Password reset successful! Login with your new password.</div>
            </c:if>
            <c:if test="${param.msg == 'accountdeleted'}">
                <div class="alert alert-success"><i class="fas fa-check-circle"></i> Account deleted successfully.</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="post" class="auth-form" id="loginForm" novalidate>
                <div class="form-group">
                    <label><i class="fas fa-envelope"></i> Email</label>
                    <input type="email" name="email" placeholder="Enter your email" class="form-input" id="loginEmail" autocomplete="email">
                    <div class="field-error" id="emailErr">Please enter a valid email address</div>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-lock"></i> Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="password" placeholder="Enter your password" class="form-input" id="loginPassword" autocomplete="current-password">
                        <button type="button" class="toggle-password" onclick="togglePassword('loginPassword')"><i class="fas fa-eye"></i></button>
                    </div>
                    <div class="field-error" id="passErr">Password is required</div>
                </div>
                <div class="form-options">
                    <label class="checkbox-label">
                        <input type="checkbox" name="remember"> Remember me
                    </label>
                    <a href="${pageContext.request.contextPath}/forgot-password" class="forgot-link">Forgot Password?</a>
                </div>
                <button type="submit" class="btn btn-primary btn-block" id="loginBtn">
                    <span>Sign In</span><i class="fas fa-arrow-right"></i>
                </button>
            </form>

            <div class="auth-footer">
                <p>Don't have an account? <a href="${pageContext.request.contextPath}/register">Sign Up</a></p>
                <a href="${pageContext.request.contextPath}/admin/login" class="admin-link"><i class="fas fa-shield-alt"></i> Admin Login</a>
            </div>
        </div>
    </div>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        const loginForm = document.getElementById('loginForm');
        const emailInput = document.getElementById('loginEmail');
        const passInput  = document.getElementById('loginPassword');
        const emailErr   = document.getElementById('emailErr');
        const passErr    = document.getElementById('passErr');

        function validateEmail(v) { return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v.trim()); }

        emailInput.addEventListener('blur', () => {
            if (!validateEmail(emailInput.value)) {
                emailInput.classList.add('is-invalid'); emailErr.classList.add('show');
            } else {
                emailInput.classList.remove('is-invalid'); emailErr.classList.remove('show');
                emailInput.classList.add('is-valid');
            }
        });
        passInput.addEventListener('input', () => {
            if (passInput.value.length > 0) {
                passErr.classList.remove('show'); passInput.classList.remove('is-invalid');
            }
        });

        loginForm.addEventListener('submit', function(e) {
            let valid = true;
            if (!validateEmail(emailInput.value)) {
                emailInput.classList.add('is-invalid'); emailErr.classList.add('show'); valid = false;
            }
            if (passInput.value.trim() === '') {
                passInput.classList.add('is-invalid'); passErr.classList.add('show'); valid = false;
            }
            if (!valid) { e.preventDefault(); return; }
            // Show loading on button
            const btn = document.getElementById('loginBtn');
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Signing in...';
            btn.disabled = true;
        });
    </script>
</body>
</html>

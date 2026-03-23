<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineBook - Verify OTP</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="auth-page">
    <div class="auth-container">
        <div class="auth-card glass-card animate-fadeIn otp-card">
            <div class="auth-header">
                <div class="otp-icon"><i class="fas fa-shield-alt"></i></div>
                <h2>OTP Verification</h2>
                <p>Enter the 6-digit code sent to <strong>${sessionScope.otpEmail}</strong></p>
            </div>
            <c:if test="${not empty error}">
                <div class="alert alert-danger animate-shake"><i class="fas fa-exclamation-circle"></i> ${error}</div>
            </c:if>
            <form action="${pageContext.request.contextPath}/otp" method="post" class="auth-form">
                <input type="hidden" name="action" value="verify">
                <div class="otp-inputs">
                    <input type="text" maxlength="1" class="otp-digit" data-index="0" autofocus>
                    <input type="text" maxlength="1" class="otp-digit" data-index="1">
                    <input type="text" maxlength="1" class="otp-digit" data-index="2">
                    <input type="text" maxlength="1" class="otp-digit" data-index="3">
                    <input type="text" maxlength="1" class="otp-digit" data-index="4">
                    <input type="text" maxlength="1" class="otp-digit" data-index="5">
                </div>
                <input type="hidden" name="otp" id="otpValue">
                <button type="submit" class="btn btn-primary btn-block" id="verifyOtpBtn" onclick="collectOTP()">
                    <span>Verify OTP</span><i class="fas fa-check"></i>
                </button>
            </form>
            <div class="otp-footer">
                <p>Didn't receive the code?</p>
                <button class="btn btn-outline" id="resendOtpBtn" onclick="resendOTP()">
                    <i class="fas fa-redo"></i> Resend OTP <span id="otpTimer"></span>
                </button>
                <p class="otp-note"><i class="fas fa-info-circle"></i> OTP expires in 5 minutes</p>
            </div>
        </div>
    </div>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        // OTP input auto-focus
        document.querySelectorAll('.otp-digit').forEach((input, idx, inputs) => {
            input.addEventListener('input', () => {
                if (input.value.length === 1 && idx < inputs.length - 1) inputs[idx + 1].focus();
            });
            input.addEventListener('keydown', (e) => {
                if (e.key === 'Backspace' && !input.value && idx > 0) inputs[idx - 1].focus();
            });
        });
        function collectOTP() {
            let otp = '';
            document.querySelectorAll('.otp-digit').forEach(i => otp += i.value);
            document.getElementById('otpValue').value = otp;
        }
        function resendOTP() {
            fetch('${pageContext.request.contextPath}/otp', {
                method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'action=resend'
            }).then(r => r.json()).then(d => {
                if (d.success) alert('OTP resent!');
            });
        }
    </script>
</body>
</html>

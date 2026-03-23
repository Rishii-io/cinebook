<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineBook - Register</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="auth-page">
    <div class="auth-container" style="max-width:480px;">
        <div class="auth-card glass-card animate-fadeIn">
            <div class="auth-header">
                <div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div>
                <h2>Create Account</h2>
                <p>Join us for the best movie experience</p>
            </div>
            <c:if test="${not empty error}">
                <div class="alert alert-danger animate-shake"><i class="fas fa-exclamation-circle"></i> ${error}</div>
            </c:if>
            <form action="${pageContext.request.contextPath}/register" method="post" class="auth-form" id="registerForm" novalidate>
                <div class="form-group">
                    <label><i class="fas fa-user"></i> Full Name</label>
                    <input type="text" name="fullName" placeholder="Enter your full name" class="form-input" id="regName" autocomplete="name" value="${param.fullName}">
                    <div class="field-error" id="nameErr">Full name is required (min 2 chars)</div>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-envelope"></i> Email</label>
                    <input type="email" name="email" placeholder="Enter your email" class="form-input" id="regEmail" autocomplete="email" value="${param.email}">
                    <div class="field-error" id="emailErr">Please enter a valid email address</div>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-phone"></i> Phone <span style="color:var(--text-muted);font-weight:400;">(optional)</span></label>
                    <input type="tel" name="phone" placeholder="10-digit mobile number" class="form-input" id="regPhone" autocomplete="tel" value="${param.phone}">
                    <div class="field-error" id="phoneErr">Enter a valid 10-digit phone number</div>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-lock"></i> Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="password" placeholder="Min 6 characters" class="form-input" id="regPassword" minlength="6" autocomplete="new-password">
                        <button type="button" class="toggle-password" onclick="togglePassword('regPassword')"><i class="fas fa-eye"></i></button>
                    </div>
                    <div class="strength-bar"><div class="strength-fill" id="strengthFill"></div></div>
                    <div class="strength-text" id="strengthText"></div>
                    <div class="field-error" id="passErr">Password must be at least 6 characters</div>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-lock"></i> Confirm Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="confirmPassword" placeholder="Repeat password" class="form-input" id="regConfirmPassword" autocomplete="new-password">
                        <button type="button" class="toggle-password" onclick="togglePassword('regConfirmPassword')"><i class="fas fa-eye"></i></button>
                    </div>
                    <div class="field-error" id="confirmErr">Passwords do not match</div>
                </div>
                <button type="submit" class="btn btn-primary btn-block" id="registerBtn">
                    <span>Create Account</span><i class="fas fa-user-plus"></i>
                </button>
            </form>
            <div class="auth-footer">
                <p>Already have an account? <a href="${pageContext.request.contextPath}/login">Sign In</a></p>
            </div>
        </div>
    </div>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        const form = document.getElementById('registerForm');
        const f = {
            name:    { el: document.getElementById('regName'),            err: document.getElementById('nameErr') },
            email:   { el: document.getElementById('regEmail'),           err: document.getElementById('emailErr') },
            phone:   { el: document.getElementById('regPhone'),           err: document.getElementById('phoneErr') },
            pass:    { el: document.getElementById('regPassword'),        err: document.getElementById('passErr') },
            confirm: { el: document.getElementById('regConfirmPassword'), err: document.getElementById('confirmErr') },
        };
        const fill = document.getElementById('strengthFill');
        const stext = document.getElementById('strengthText');

        function showErr(fld) { fld.el.classList.add('is-invalid'); fld.el.classList.remove('is-valid'); fld.err.classList.add('show'); }
        function clearErr(fld) { fld.el.classList.remove('is-invalid'); fld.el.classList.add('is-valid'); fld.err.classList.remove('show'); }
        function isEmail(v) { return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v.trim()); }

        // Password strength
        f.pass.el.addEventListener('input', function() {
            const v = this.value;
            let s = 0;
            if (v.length >= 6) s++;
            if (v.length >= 10) s++;
            if (/[A-Z]/.test(v)) s++;
            if (/[0-9]/.test(v)) s++;
            if (/[^A-Za-z0-9]/.test(v)) s++;
            const levels = [
                { w:'0%', c:'transparent', l:'' },
                { w:'25%', c:'#ef4444', l:'Weak' },
                { w:'50%', c:'#f59e0b', l:'Fair' },
                { w:'75%', c:'#06b6d4', l:'Good' },
                { w:'100%', c:'#10b981', l:'Strong' },
            ];
            const lvl = levels[Math.min(s, 4)];
            fill.style.width = lvl.w; fill.style.background = lvl.c;
            stext.textContent = lvl.l; stext.style.color = lvl.c;
        });
        // Confirm match
        f.confirm.el.addEventListener('input', function() {
            if (f.pass.el.value !== this.value) showErr(f.confirm); else clearErr(f.confirm);
        });
        // Blur validation
        f.name.el.addEventListener('blur', () => f.name.el.value.trim().length >= 2 ? clearErr(f.name) : showErr(f.name));
        f.email.el.addEventListener('blur', () => isEmail(f.email.el.value) ? clearErr(f.email) : showErr(f.email));
        f.phone.el.addEventListener('blur', () => {
            const v = f.phone.el.value.trim();
            if (v === '' || /^[6-9]\d{9}$/.test(v)) clearErr(f.phone); else showErr(f.phone);
        });
        f.pass.el.addEventListener('blur', () => f.pass.el.value.length >= 6 ? clearErr(f.pass) : showErr(f.pass));

        // Submit
        form.addEventListener('submit', function(e) {
            let ok = true;
            if (f.name.el.value.trim().length < 2)   { showErr(f.name);    ok = false; }
            if (!isEmail(f.email.el.value))           { showErr(f.email);   ok = false; }
            if (f.pass.el.value.length < 6)           { showErr(f.pass);    ok = false; }
            if (f.pass.el.value !== f.confirm.el.value) { showErr(f.confirm); ok = false; }
            const phone = f.phone.el.value.trim();
            if (phone !== '' && !/^[6-9]\d{9}$/.test(phone)) { showErr(f.phone); ok = false; }
            if (!ok) { e.preventDefault(); return; }
            const btn = document.getElementById('registerBtn');
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Creating...';
            btn.disabled = true;
        });
    </script>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.fn" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - CineBook</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <nav class="navbar"><div class="nav-container">
        <a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/home" class="nav-link"><i class="fas fa-home"></i></a>
            <a href="${pageContext.request.contextPath}/user/booking-history" class="nav-link"><i class="fas fa-ticket-alt"></i></a>
            <button class="theme-toggle" onclick="toggleTheme()"><i class="fas fa-moon"></i></button>
        </div>
    </div></nav>

    <div class="profile-page">

        <!-- Alert messages -->
        <div class="container" style="padding-top:20px;">
            <c:if test="${param.msg == 'updated'}"><div class="alert alert-success"><i class="fas fa-check-circle"></i> Profile updated successfully!</div></c:if>
            <c:if test="${param.msg == 'passwordchanged'}"><div class="alert alert-success"><i class="fas fa-check-circle"></i> Password changed successfully!</div></c:if>
            <c:if test="${param.error == 'wrongpassword'}"><div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> Current password is incorrect. Please try again.</div></c:if>
        </div>

        <!-- Banner with avatar -->
        <div style="position:relative; margin-bottom: 70px;">
            <div class="profile-banner">
                <!-- Decorative film strip -->
                <div style="position:absolute;bottom:16px;right:24px;opacity:0.15;font-size:3rem;">🎬🎥🎞️</div>
            </div>
            <!-- Initials Avatar -->
            <div class="profile-avatar-wrap" title="${user.fullName}">
                ${fn:substring(user.fullName, 0, 1)}
            </div>
        </div>

        <!-- Profile Header -->
        <div class="profile-header-content container">
            <div class="profile-info">
                <h1>${user.fullName}</h1>
                <p class="profile-email"><i class="fas fa-envelope" style="color:var(--accent-primary);margin-right:6px;"></i>${user.email}</p>
                <c:if test="${not empty user.phone}">
                    <p class="profile-phone"><i class="fas fa-phone" style="color:var(--accent-primary);margin-right:6px;"></i>${user.phone}</p>
                </c:if>
                <p class="profile-since"><i class="fas fa-calendar-check" style="margin-right:4px;"></i>Member since <fmt:formatDate value="${user.createdAt}" pattern="MMM yyyy"/></p>
                <div class="profile-stats">
                    <div class="stat"><span class="stat-num">${totalBookings}</span><span class="stat-label">Bookings</span></div>
                    <div class="stat"><span class="stat-num">${notifCount}</span><span class="stat-label">Alerts</span></div>
                    <div class="stat"><span class="stat-num">${wishlistCount != null ? wishlistCount : 0}</span><span class="stat-label">Wishlist</span></div>
                </div>
            </div>
            <a href="${pageContext.request.contextPath}/user/profile?action=edit" class="btn btn-outline">
                <i class="fas fa-edit"></i> Edit Profile
            </a>
        </div>

        <!-- Action Cards -->
        <div class="profile-actions-grid">
            <a href="${pageContext.request.contextPath}/user/booking-history" class="action-card glass-card" style="text-decoration:none;">
                <i class="fas fa-ticket-alt"></i><span>My Bookings</span><small>${totalBookings} total</small>
            </a>
            <a href="${pageContext.request.contextPath}/user/wishlist" class="action-card glass-card" style="text-decoration:none;">
                <i class="fas fa-heart"></i><span>Wishlist</span><small>Saved movies</small>
            </a>
            <a href="${pageContext.request.contextPath}/user/notifications" class="action-card glass-card" style="text-decoration:none;">
                <i class="fas fa-bell"></i><span>Notifications</span>
                <small><c:choose><c:when test="${notifCount > 0}">${notifCount} unread</c:when><c:otherwise>All caught up</c:otherwise></c:choose></small>
            </a>
            <div class="action-card glass-card" onclick="document.getElementById('changePwdModal').style.display='flex'">
                <i class="fas fa-key"></i><span>Password</span><small>Change password</small>
            </div>
            <div class="action-card glass-card danger" onclick="if(confirm('Delete your account? This is permanent!'))document.getElementById('deleteForm').submit()">
                <i class="fas fa-trash"></i><span>Delete Account</span><small>Permanent action</small>
            </div>
        </div>

        <!-- Recent Bookings Preview -->
        <c:if test="${not empty bookings}">
        <div class="profile-recent container">
            <h3><i class="fas fa-history" style="color:var(--accent-primary);"></i> Recent Bookings</h3>
            <c:forEach var="b" items="${bookings}" begin="0" end="2">
                <a href="${pageContext.request.contextPath}/user/booking-confirm?id=${b.bookingId}" class="recent-booking-mini glass-card" style="text-decoration:none;display:flex;">
                    <img src="${b.moviePoster}" alt="${b.movieTitle}" onerror="this.style.display='none'">
                    <div class="rb-info">
                        <div class="rb-title">${b.movieTitle}</div>
                        <div class="rb-meta"><i class="fas fa-calendar"></i> ${b.showDate} &nbsp; <i class="fas fa-couch"></i> ${b.totalSeats} seats &nbsp; <i class="fas fa-tag"></i> ₹${b.totalAmount}</div>
                        <div class="rb-meta"><span class="status-badge status-${b.status.toLowerCase()}" style="font-size:0.7rem;padding:2px 8px;">${b.status}</span></div>
                    </div>
                    <span style="color:var(--text-muted);align-self:center;"><i class="fas fa-chevron-right"></i></span>
                </a>
            </c:forEach>
            <c:if test="${totalBookings > 3}">
                <a href="${pageContext.request.contextPath}/user/booking-history" class="btn btn-outline btn-sm" style="margin-top:8px;">View all ${totalBookings} bookings <i class="fas fa-arrow-right"></i></a>
            </c:if>
        </div>
        </c:if>
    </div>

    <!-- Change Password Modal -->
    <div class="modal" id="changePwdModal">
        <div class="modal-content glass-card">
            <div class="modal-header">
                <h3><i class="fas fa-key" style="color:var(--accent-primary);"></i> Change Password</h3>
                <button onclick="document.getElementById('changePwdModal').style.display='none'" class="modal-close"><i class="fas fa-times"></i></button>
            </div>
            <form action="${pageContext.request.contextPath}/user/profile" method="post" id="changePwdForm">
                <input type="hidden" name="action" value="changePassword">
                <div class="form-group">
                    <label>Current Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="oldPassword" required class="form-input" id="oldPwd" placeholder="Enter current password">
                        <button type="button" class="toggle-password" onclick="togglePassword('oldPwd')"><i class="fas fa-eye"></i></button>
                    </div>
                </div>
                <div class="form-group">
                    <label>New Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="newPassword" required class="form-input" id="newPwd" placeholder="Min 6 characters" minlength="6">
                        <button type="button" class="toggle-password" onclick="togglePassword('newPwd')"><i class="fas fa-eye"></i></button>
                    </div>
                    <div class="strength-bar"><div class="strength-fill" id="strengthFill"></div></div>
                    <div class="strength-text" id="strengthText"></div>
                </div>
                <div class="form-group">
                    <label>Confirm New Password</label>
                    <input type="password" name="confirmNewPassword" required class="form-input" id="confirmNewPwd" placeholder="Repeat new password">
                    <div class="field-error" id="pwdMatchErr">Passwords do not match</div>
                </div>
                <button type="submit" class="btn btn-primary btn-block" id="changePwdBtn">
                    <i class="fas fa-shield-alt"></i> Update Password
                </button>
            </form>
        </div>
    </div>

    <form id="deleteForm" action="${pageContext.request.contextPath}/user/profile" method="post">
        <input type="hidden" name="action" value="delete">
    </form>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        // Password strength + match validation
        const newPwd = document.getElementById('newPwd');
        const confirmPwd = document.getElementById('confirmNewPwd');
        const fill = document.getElementById('strengthFill');
        const text = document.getElementById('strengthText');
        const matchErr = document.getElementById('pwdMatchErr');

        if (newPwd) newPwd.addEventListener('input', function() {
            const v = this.value, len = v.length;
            let score = 0;
            if (len >= 6) score++;
            if (len >= 10) score++;
            if (/[A-Z]/.test(v)) score++;
            if (/[0-9]/.test(v)) score++;
            if (/[^A-Za-z0-9]/.test(v)) score++;
            const levels = [
                { w: '0%', c: 'transparent', l: '' },
                { w: '25%', c: '#ef4444', l: 'Weak' },
                { w: '50%', c: '#f59e0b', l: 'Fair' },
                { w: '75%', c: '#06b6d4', l: 'Good' },
                { w: '100%', c: '#10b981', l: 'Strong' },
            ];
            const s = Math.min(score, 4);
            fill.style.width = levels[s].w;
            fill.style.background = levels[s].c;
            text.textContent = levels[s].l;
            text.style.color = levels[s].c;
        });

        if (confirmPwd) confirmPwd.addEventListener('input', function() {
            if (newPwd.value !== this.value) {
                matchErr.classList.add('show');
            } else {
                matchErr.classList.remove('show');
            }
        });

        document.getElementById('changePwdForm').addEventListener('submit', function(e) {
            if (newPwd.value !== confirmPwd.value) {
                e.preventDefault();
                matchErr.classList.add('show');
            }
        });

        // Auto-open modal if wrong password error
        <c:if test="${param.error == 'wrongpassword'}">
        document.getElementById('changePwdModal').style.display = 'flex';
        </c:if>
    </script>
</body>
</html>

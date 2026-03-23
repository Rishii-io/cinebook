<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><title>500 - Server Error</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="auth-page">
    <div class="auth-container">
        <div class="auth-card glass-card" style="text-align:center;">
            <h1 style="font-size:4rem;color:var(--danger);">500</h1>
            <h2>Server Error</h2>
            <p style="color:var(--text-secondary);margin:16px 0;">Something went wrong.</p>
            <a href="${pageContext.request.contextPath}/home" class="btn btn-primary"><i class="fas fa-home"></i> Go Home</a>
        </div>
    </div>
</body>
</html>

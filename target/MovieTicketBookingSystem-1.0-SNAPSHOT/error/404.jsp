<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>404 - Page Not Found</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #1a1a2e; color: #fff; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }
        .container { text-align: center; }
        h1 { font-size: 6rem; margin: 0; color: #e94560; }
        p { font-size: 1.2rem; color: #aaa; }
        a { color: #e94560; text-decoration: none; border: 2px solid #e94560; padding: 10px 20px; border-radius: 5px; transition: all 0.3s; }
        a:hover { background: #e94560; color: #fff; }
    </style>
</head>
<body>
    <div class="container">
        <h1>404</h1>
        <p>The page you're looking for doesn't exist.</p>
        <br>
        <a href="${pageContext.request.contextPath}/home">Go Home</a>
    </div>
</body>
</html>

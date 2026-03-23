<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.moviebooking.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Diagnostic & Reset - CineBook</title>
    <style>
        body { font-family: sans-serif; padding: 20px; background: #f4f4f4; }
        .card { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); max-width: 800px; margin: auto; }
        .success { color: green; font-weight: bold; }
        .fail { color: red; font-weight: bold; }
        table { border-collapse: collapse; margin-top: 10px; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #eee; }
        .btn { display: inline-block; padding: 8px 12px; border-radius: 4px; border: none; cursor: pointer; text-decoration: none; font-size: 14px; }
        .btn-primary { background: #007bff; color: white; }
        .btn-danger { background: #dc3545; color: white; }
        hr { border: 0; border-top: 1px solid #eee; margin: 20px 0; }
    </style>
</head>
<body>
    <div class="card">
        <h1>🔍 Database Diagnostic & Reset Tool</h1>
        <hr>
        <%
            String resetEmail = request.getParameter("resetEmail");
            if (resetEmail != null) {
                try (Connection conn = DBConnection.getInstance().getConnection()) {
                    String salt = "salt123";
                    String hash = PasswordUtil.hashPassword("admin123", salt);
                    PreparedStatement ps = conn.prepareStatement("UPDATE admins SET password_hash=?, password_salt=? WHERE email=?");
                    ps.setString(1, hash);
                    ps.setString(2, salt);
                    ps.setString(3, resetEmail);
                    int rows = ps.executeUpdate();
                    if (rows > 0) {
                        out.println("<div style='background:#d4edda; color:#155724; padding:15px; border-radius:4px; margin-bottom:20px;'>");
                        out.println("✅ Password for <b>" + resetEmail + "</b> has been reset to: <code style='font-size:1.2em;'>admin123</code>");
                        out.println("</div>");
                    } else {
                        out.println("<p class='fail'>❌ Could not find admin with email: " + resetEmail + "</p>");
                    }
                } catch (Exception e) {
                    out.println("<p class='fail'>❌ Reset failed: " + e.getMessage() + "</p>");
                }
            }

            Connection conn = null;
            try {
                conn = DBConnection.getInstance().getConnection();
                out.println("<p>Connection Status: <span class='success'>CONNECTED ✅</span></p>");
                
                Statement stmt = conn.createStatement();
                ResultSet rsAdmins = stmt.executeQuery("SELECT count(*) FROM admins");
                int adminCount = 0; if (rsAdmins.next()) adminCount = rsAdmins.getInt(1);
                out.println("<p>Total Admins in Database: <b>" + adminCount + "</b></p>");
                
                if (adminCount > 0) {
                    ResultSet rsAllAdmins = stmt.executeQuery("SELECT email, role FROM admins");
                    out.println("<h3>Admin accounts found:</h3>");
                    out.println("<table><tr><th>Email</th><th>Role</th><th>Action</th></tr>");
                    while (rsAllAdmins.next()) {
                        String email = rsAllAdmins.getString("email");
                        out.println("<tr><td>" + email + "</td><td>" + rsAllAdmins.getString("role") + "</td>");
                        out.println("<td><form style='margin:0;' method='post'><input type='hidden' name='resetEmail' value='"+email+"'><button type='submit' class='btn btn-danger' onclick='return confirm(\"Reset password for "+email+" to admin123?\")'>Reset to 'admin123'</button></form></td></tr>");
                    }
                    out.println("</table>");
                }
                
                ResultSet rsUsers = stmt.executeQuery("SELECT count(*) FROM users");
                int userCount = 0; if (rsUsers.next()) userCount = rsUsers.getInt(1);
                out.println("<p>Total Users in Database: <b>" + userCount + "</b></p>");
                
            } catch (Exception e) {
                out.println("<p>Connection Status: <span class='fail'>FAILED ❌</span></p>");
                out.println("<pre style='background:#fee; padding:10px;'>" + e.toString() + "</pre>");
            } finally {
                if (conn != null) try { conn.close(); } catch(Exception e) {}
            }
        %>
        <hr>
        <div style="display: flex; gap: 10px;">
            <a href="admin/login" class="btn btn-primary">Go to Admin Login</a>
            <a href="login" class="btn btn-primary">Go to User Login</a>
            <a href="home" class="btn btn-primary">Go to Home Page</a>
        </div>
    </div>
</body>
</html>

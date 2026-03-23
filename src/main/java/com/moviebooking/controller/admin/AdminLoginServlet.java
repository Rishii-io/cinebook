package com.moviebooking.controller.admin;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import com.moviebooking.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet(name = "AdminLoginServlet", urlPatterns = {"/admin/login", "/admin/logout"})
public class AdminLoginServlet extends HttpServlet {
    private AdminDAO adminDAO;
    private TokenDAO tokenDAO;
    @Override public void init() {
        adminDAO = DAOFactory.getInstance().getAdminDAO();
        tokenDAO = DAOFactory.getInstance().getTokenDAO();
    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        if ("/admin/logout".equals(req.getServletPath())) {
            HttpSession s = req.getSession(false);
            if (s != null) s.invalidate();
            Cookie c = new Cookie("adminToken", ""); c.setMaxAge(0); c.setPath("/"); res.addCookie(c);
            res.sendRedirect(req.getContextPath() + "/admin/login");
        } else {
            req.getRequestDispatcher("/admin/login.jsp").forward(req, res);
        }
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        Admin admin = adminDAO.findByEmail(email);
        if (admin != null && PasswordUtil.verifyPassword(password, admin.getPasswordHash(), admin.getPasswordSalt())) {
            String token = JWTUtil.generateToken(admin.getAdminId(), admin.getEmail(), admin.getRole());
            Token t = new Token(); t.setAdminId(admin.getAdminId()); t.setTokenValue(token);
            t.setTokenType("ADMIN"); t.setExpiresAt(new Timestamp(System.currentTimeMillis() + 24*60*60*1000));
            tokenDAO.insert(t);
            HttpSession session = req.getSession(true);
            session.setAttribute("adminId", admin.getAdminId());
            session.setAttribute("adminEmail", admin.getEmail());
            session.setAttribute("adminName", admin.getFullName());
            session.setAttribute("adminRole", admin.getRole());
            Cookie c = new Cookie("adminToken", token); c.setMaxAge(24*60*60); c.setPath("/"); res.addCookie(c);
            res.sendRedirect(req.getContextPath() + "/admin/dashboard");
        } else {
            req.setAttribute("error", "Invalid credentials");
            req.getRequestDispatcher("/admin/login.jsp").forward(req, res);
        }
    }
}

package com.moviebooking.controller;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import com.moviebooking.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet(name = "AuthServlet", urlPatterns = {"/login", "/register", "/logout", "/forgot-password", "/reset-password"})
public class AuthServlet extends HttpServlet {
    private UserDAO userDAO;
    private TokenDAO tokenDAO;
    private OTPDAO otpDAO;

    @Override
    public void init() {
        DAOFactory factory = DAOFactory.getInstance();
        userDAO = factory.getUserDAO();
        tokenDAO = factory.getTokenDAO();
        otpDAO = factory.getOTPDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/login":
                req.getRequestDispatcher("/user/login.jsp").forward(req, res);
                break;
            case "/register":
                req.getRequestDispatcher("/user/register.jsp").forward(req, res);
                break;
            case "/logout":
                HttpSession session = req.getSession(false);
                if (session != null) {
                    String token = (String) session.getAttribute("authToken");
                    if (token != null) tokenDAO.deactivate(token);
                    session.invalidate();
                }
                Cookie cookie = new Cookie("authToken", "");
                cookie.setMaxAge(0);
                cookie.setPath("/");
                res.addCookie(cookie);
                res.sendRedirect(req.getContextPath() + "/login?msg=loggedout");
                break;
            case "/forgot-password":
                req.getRequestDispatcher("/user/forgot-password.jsp").forward(req, res);
                break;
            default:
                res.sendRedirect(req.getContextPath() + "/login");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/login": handleLogin(req, res); break;
            case "/register": handleRegister(req, res); break;
            case "/forgot-password": handleForgotPassword(req, res); break;
            case "/reset-password": handleResetPassword(req, res); break;
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "Email and password are required");
            req.getRequestDispatcher("/user/login.jsp").forward(req, res);
            return;
        }

        User user = userDAO.findByEmail(email);
        if (user == null || !PasswordUtil.verifyPassword(password, user.getPasswordHash(), user.getPasswordSalt())) {
            req.setAttribute("error", "Invalid email or password");
            req.getRequestDispatcher("/user/login.jsp").forward(req, res);
            return;
        }

        if (user.isBlocked()) {
            req.setAttribute("error", "Your account has been blocked. Contact support.");
            req.getRequestDispatcher("/user/login.jsp").forward(req, res);
            return;
        }

        if (!user.isVerified()) {
            // Send OTP for verification
            String otp = OTPUtil.generateOTP();
            OTPVerification otpVer = new OTPVerification();
            otpVer.setEmail(email);
            otpVer.setOtpCode(otp);
            otpVer.setPurpose("REGISTRATION");
            otpVer.setExpiresAt(new Timestamp(OTPUtil.getExpiryTime()));
            otpDAO.insert(otpVer);
            OTPUtil.sendOTPEmail(email, otp, "REGISTRATION");

            req.getSession().setAttribute("otpEmail", email);
            req.getSession().setAttribute("otpPurpose", "REGISTRATION");
            res.sendRedirect(req.getContextPath() + "/otp?action=verify");
            return;
        }

        // Generate JWT token
        String token = JWTUtil.generateToken(user.getUserId(), user.getEmail(), "USER");

        // Store token in DB
        Token tokenObj = new Token();
        tokenObj.setUserId(user.getUserId());
        tokenObj.setTokenValue(token);
        tokenObj.setTokenType("USER");
        tokenObj.setExpiresAt(new Timestamp(System.currentTimeMillis() + 24 * 60 * 60 * 1000));
        tokenDAO.insert(tokenObj);

        // Set session
        HttpSession session = req.getSession(true);
        session.setAttribute("userId", user.getUserId());
        session.setAttribute("userEmail", user.getEmail());
        session.setAttribute("userName", user.getFullName());
        session.setAttribute("authToken", token);
        session.setMaxInactiveInterval(30 * 60);

        // Set cookie
        Cookie authCookie = new Cookie("authToken", token);
        authCookie.setMaxAge(24 * 60 * 60);
        authCookie.setPath("/");
        res.addCookie(authCookie);

        res.sendRedirect(req.getContextPath() + "/home");
    }

    private void handleRegister(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        // Validation
        if (fullName == null || email == null || password == null || fullName.isEmpty() || email.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "All fields are required");
            req.getRequestDispatcher("/user/register.jsp").forward(req, res);
            return;
        }
        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Passwords do not match");
            req.getRequestDispatcher("/user/register.jsp").forward(req, res);
            return;
        }
        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters");
            req.getRequestDispatcher("/user/register.jsp").forward(req, res);
            return;
        }
        if (userDAO.findByEmail(email) != null) {
            req.setAttribute("error", "Email already registered");
            req.getRequestDispatcher("/user/register.jsp").forward(req, res);
            return;
        }

        // Hash password
        String salt = PasswordUtil.generateSalt();
        String hash = PasswordUtil.hashPassword(password, salt);

        User user = new User(fullName, email, phone, hash, salt);
        user.setVerified(false);

        if (userDAO.insert(user)) {
            // Send OTP
            String otp = OTPUtil.generateOTP();
            OTPVerification otpVer = new OTPVerification();
            otpVer.setEmail(email);
            otpVer.setOtpCode(otp);
            otpVer.setPurpose("REGISTRATION");
            otpVer.setExpiresAt(new Timestamp(OTPUtil.getExpiryTime()));
            otpDAO.insert(otpVer);
            OTPUtil.sendOTPEmail(email, otp, "REGISTRATION");

            req.getSession().setAttribute("otpEmail", email);
            req.getSession().setAttribute("otpPurpose", "REGISTRATION");
            req.getSession().setAttribute("pendingUserId", user.getUserId());
            res.sendRedirect(req.getContextPath() + "/otp?action=verify");
        } else {
            req.setAttribute("error", "Registration failed. Please try again.");
            req.getRequestDispatcher("/user/register.jsp").forward(req, res);
        }
    }

    private void handleForgotPassword(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String email = req.getParameter("email");
        User user = userDAO.findByEmail(email);
        if (user != null) {
            String otp = OTPUtil.generateOTP();
            OTPVerification otpVer = new OTPVerification();
            otpVer.setEmail(email);
            otpVer.setOtpCode(otp);
            otpVer.setPurpose("PASSWORD_RESET");
            otpVer.setExpiresAt(new Timestamp(OTPUtil.getExpiryTime()));
            otpDAO.insert(otpVer);
            OTPUtil.sendOTPEmail(email, otp, "PASSWORD_RESET");
        }
        req.getSession().setAttribute("otpEmail", email);
        req.getSession().setAttribute("otpPurpose", "PASSWORD_RESET");
        res.sendRedirect(req.getContextPath() + "/otp?action=verify");
    }

    private void handleResetPassword(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String email = (String) req.getSession().getAttribute("resetEmail");
        String password = req.getParameter("password");
        if (email != null && password != null && password.length() >= 6) {
            User user = userDAO.findByEmail(email);
            if (user != null) {
                String salt = PasswordUtil.generateSalt();
                String hash = PasswordUtil.hashPassword(password, salt);
                userDAO.updatePassword(user.getUserId(), hash, salt);
                req.getSession().removeAttribute("resetEmail");
                res.sendRedirect(req.getContextPath() + "/login?msg=passwordreset");
                return;
            }
        }
        req.setAttribute("error", "Password reset failed");
        req.getRequestDispatcher("/user/login.jsp").forward(req, res);
    }
}

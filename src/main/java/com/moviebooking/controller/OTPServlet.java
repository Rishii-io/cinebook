package com.moviebooking.controller;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import com.moviebooking.util.OTPUtil;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Timestamp;

@WebServlet(name = "OTPServlet", urlPatterns = {"/otp"})
public class OTPServlet extends HttpServlet {
    private OTPDAO otpDAO;
    private UserDAO userDAO;

    @Override
    public void init() {
        otpDAO = DAOFactory.getInstance().getOTPDAO();
        userDAO = DAOFactory.getInstance().getUserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("verify".equals(action)) {
            req.getRequestDispatcher("/user/otp-verify.jsp").forward(req, res);
        } else {
            res.sendRedirect(req.getContextPath() + "/login");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("verify".equals(action)) {
            verifyOTP(req, res);
        } else if ("resend".equals(action)) {
            resendOTP(req, res);
        }
    }

    private void verifyOTP(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession();
        String email = (String) session.getAttribute("otpEmail");
        String purpose = (String) session.getAttribute("otpPurpose");
        String otp = req.getParameter("otp");

        if (email == null || purpose == null || otp == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        OTPVerification otpVer = otpDAO.findLatest(email, purpose);
        if (otpVer != null && otpVer.getOtpCode().equals(otp) && !otpVer.isExpired()) {
            otpDAO.markVerified(otpVer.getOtpId());

            switch (purpose) {
                case "REGISTRATION":
                    User user = userDAO.findByEmail(email);
                    if (user != null) {
                        user.setVerified(true);
                        // Direct SQL update for verification
                        try (java.sql.Connection c = com.moviebooking.util.DBConnection.getInstance().getConnection();
                             java.sql.PreparedStatement ps = c.prepareStatement("UPDATE users SET is_verified=TRUE WHERE email=?")) {
                            ps.setString(1, email);
                            ps.executeUpdate();
                        } catch (Exception e) { e.printStackTrace(); }
                    }
                    session.removeAttribute("otpEmail");
                    session.removeAttribute("otpPurpose");
                    res.sendRedirect(req.getContextPath() + "/login?msg=verified");
                    break;
                case "PASSWORD_RESET":
                    session.setAttribute("resetEmail", email);
                    session.removeAttribute("otpEmail");
                    session.removeAttribute("otpPurpose");
                    req.getRequestDispatcher("/user/reset-password.jsp").forward(req, res);
                    break;
                case "CHANGE_PASSWORD":
                case "ACCOUNT_DELETE":
                    session.setAttribute("otpVerified_" + purpose, true);
                    session.removeAttribute("otpEmail");
                    session.removeAttribute("otpPurpose");
                    res.sendRedirect(req.getContextPath() + "/user/profile?action=" + purpose.toLowerCase());
                    break;
                default:
                    res.sendRedirect(req.getContextPath() + "/login");
            }
        } else {
            req.setAttribute("error", otpVer != null && otpVer.isExpired() ? "OTP has expired. Please request a new one." : "Invalid OTP. Please try again.");
            req.getRequestDispatcher("/user/otp-verify.jsp").forward(req, res);
        }
    }

    private void resendOTP(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession session = req.getSession();
        String email = (String) session.getAttribute("otpEmail");
        String purpose = (String) session.getAttribute("otpPurpose");

        res.setContentType("application/json");
        PrintWriter out = res.getWriter();

        if (email != null && purpose != null) {
            String otp = OTPUtil.generateOTP();
            OTPVerification otpVer = new OTPVerification();
            otpVer.setEmail(email);
            otpVer.setOtpCode(otp);
            otpVer.setPurpose(purpose);
            otpVer.setExpiresAt(new Timestamp(OTPUtil.getExpiryTime()));
            otpDAO.insert(otpVer);
            OTPUtil.sendOTPEmail(email, otp, purpose);
            out.print("{\"success\":true,\"message\":\"OTP resent successfully\"}");
        } else {
            out.print("{\"success\":false,\"message\":\"Session expired\"}");
        }
    }
}

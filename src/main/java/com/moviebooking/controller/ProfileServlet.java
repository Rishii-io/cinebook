package com.moviebooking.controller;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import com.moviebooking.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Timestamp;
import java.util.List;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/user/profile"})
public class ProfileServlet extends HttpServlet {
    private UserDAO userDAO;
    private BookingDAO bookingDAO;
    private WishlistDAO wishlistDAO;
    private OTPDAO otpDAO;
    private NotificationDAO notificationDAO;

    @Override
    public void init() {
        DAOFactory f = DAOFactory.getInstance();
        userDAO = f.getUserDAO(); bookingDAO = f.getBookingDAO();
        wishlistDAO = f.getWishlistDAO(); otpDAO = f.getOTPDAO();
        notificationDAO = f.getNotificationDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int userId = (int) req.getSession().getAttribute("userId");
        User user = userDAO.findById(userId);
        List<Booking> bookings = bookingDAO.findByUser(userId);
        int notifCount = notificationDAO.getUnreadCount(userId);

        req.setAttribute("user", user);
        req.setAttribute("bookings", bookings);
        req.setAttribute("totalBookings", bookings.size());
        req.setAttribute("notifCount", notifCount);
        req.setAttribute("wishlistCount", wishlistDAO.findByUser(userId).size());

        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            req.getRequestDispatcher("/user/edit-profile.jsp").forward(req, res);
        } else {
            req.getRequestDispatcher("/user/profile.jsp").forward(req, res);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        int userId = (int) req.getSession().getAttribute("userId");
        switch (action) {
            case "update":
                User user = userDAO.findById(userId);
                user.setFullName(req.getParameter("fullName"));
                user.setPhone(req.getParameter("phone"));
                userDAO.update(user);
                req.getSession().setAttribute("userName", user.getFullName());
                res.sendRedirect(req.getContextPath() + "/user/profile?msg=updated");
                break;
            case "changePassword":
                String oldPass = req.getParameter("oldPassword");
                String newPass = req.getParameter("newPassword");
                User u = userDAO.findById(userId);
                if (PasswordUtil.verifyPassword(oldPass, u.getPasswordHash(), u.getPasswordSalt())) {
                    String salt = PasswordUtil.generateSalt();
                    userDAO.updatePassword(userId, PasswordUtil.hashPassword(newPass, salt), salt);
                    res.sendRedirect(req.getContextPath() + "/user/profile?msg=passwordchanged");
                } else {
                    res.sendRedirect(req.getContextPath() + "/user/profile?error=wrongpassword");
                }
                break;
            case "delete":
                userDAO.delete(userId);
                req.getSession().invalidate();
                res.sendRedirect(req.getContextPath() + "/login?msg=accountdeleted");
                break;
            case "requestOTP":
                String purpose = req.getParameter("purpose");
                String email = (String) req.getSession().getAttribute("userEmail");
                String otp = OTPUtil.generateOTP();
                OTPVerification otpVer = new OTPVerification();
                otpVer.setEmail(email); otpVer.setOtpCode(otp);
                otpVer.setPurpose(purpose);
                otpVer.setExpiresAt(new Timestamp(OTPUtil.getExpiryTime()));
                otpDAO.insert(otpVer);
                OTPUtil.sendOTPEmail(email, otp, purpose);
                req.getSession().setAttribute("otpEmail", email);
                req.getSession().setAttribute("otpPurpose", purpose);
                res.sendRedirect(req.getContextPath() + "/otp?action=verify");
                break;
        }
    }
}

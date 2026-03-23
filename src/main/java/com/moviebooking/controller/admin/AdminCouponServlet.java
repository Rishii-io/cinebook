package com.moviebooking.controller.admin;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.List;

@WebServlet(name = "AdminCouponServlet", urlPatterns = {"/admin/coupons", "/admin/coupon-form", "/admin/coupon-delete"})
public class AdminCouponServlet extends HttpServlet {
    private CouponDAO couponDAO;
    @Override public void init() { couponDAO = DAOFactory.getInstance().getCouponDAO(); }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        switch (req.getServletPath()) {
            case "/admin/coupons":
                req.setAttribute("coupons", couponDAO.findAll());
                req.getRequestDispatcher("/admin/coupons.jsp").forward(req, res); break;
            case "/admin/coupon-form":
                String id = req.getParameter("id");
                if (id != null) req.setAttribute("coupon", couponDAO.findById(Integer.parseInt(id)));
                req.getRequestDispatcher("/admin/coupon-form.jsp").forward(req, res); break;
            case "/admin/coupon-delete":
                couponDAO.delete(Integer.parseInt(req.getParameter("id")));
                res.sendRedirect(req.getContextPath() + "/admin/coupons?msg=deleted"); break;
        }
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        Coupon c = new Coupon();
        String id = req.getParameter("couponId");
        c.setCode(req.getParameter("code")); c.setDescription(req.getParameter("description"));
        c.setDiscountPercent(Double.parseDouble(req.getParameter("discountPercent")));
        c.setDiscountAmount(Double.parseDouble(req.getParameter("discountAmount")));
        c.setMinOrderAmount(Double.parseDouble(req.getParameter("minOrderAmount")));
        c.setMaxDiscount(Double.parseDouble(req.getParameter("maxDiscount")));
        c.setUsageLimit(Integer.parseInt(req.getParameter("usageLimit")));
        c.setExpiryDate(Timestamp.valueOf(req.getParameter("expiryDate").replace("T"," ") + ":00"));
        c.setActive(true);
        if (id != null && !id.isEmpty()) { c.setCouponId(Integer.parseInt(id)); couponDAO.update(c); }
        else { couponDAO.insert(c); }
        res.sendRedirect(req.getContextPath() + "/admin/coupons?msg=saved");
    }
}

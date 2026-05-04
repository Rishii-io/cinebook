package com.moviebooking.controller;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import com.moviebooking.util.QRCodeUtil;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.*;
import java.util.stream.Collectors;

@WebServlet(name = "BookingServlet", urlPatterns = {"/user/booking", "/user/seats", "/user/booking-history", "/user/booking-confirm"})
public class BookingServlet extends HttpServlet {
    private BookingDAO bookingDAO;
    private SeatDAO seatDAO;
    private ShowDAO showDAO;
    private CouponDAO couponDAO;
    private PaymentDAO paymentDAO;
    private NotificationDAO notificationDAO;

    @Override
    public void init() {
        DAOFactory f = DAOFactory.getInstance();
        bookingDAO = f.getBookingDAO(); seatDAO = f.getSeatDAO();
        showDAO = f.getShowDAO(); couponDAO = f.getCouponDAO();
        paymentDAO = f.getPaymentDAO(); notificationDAO = f.getNotificationDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String path = req.getServletPath();
        HttpSession sess = req.getSession(false);
        if (sess == null || sess.getAttribute("userId") == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        int userId = (int) sess.getAttribute("userId");

        switch (path) {
            case "/user/seats":
                int showId = Integer.parseInt(req.getParameter("showId"));
                Show show = showDAO.findById(showId);
                List<Seat> seats = seatDAO.findByShow(showId);
                // Auto-generate seats if none exist for this show
                if (seats.isEmpty() && show != null) {
                    seatDAO.generateSeatsForShow(showId, show.getBasePrice());
                    seats = seatDAO.findByShow(showId);
                }
                // Group seats by row using Stream API
                // Reverse order: Regular rows at top (near screen), VIP rows at bottom (far from screen)
                Map<String, List<Seat>> seatsByRow = seats.stream()
                    .collect(Collectors.groupingBy(Seat::getSeatRow,
                        () -> new TreeMap<>(java.util.Comparator.reverseOrder()),
                        Collectors.toList()));
                req.setAttribute("show", show);
                req.setAttribute("seats", seats);
                req.setAttribute("seatsByRow", seatsByRow);
                req.setAttribute("coupons", couponDAO.findActive());
                req.getRequestDispatcher("/user/select-seats.jsp").forward(req, res);
                break;
            case "/user/booking-history":
                List<Booking> bookings = bookingDAO.findByUser(userId);
                req.setAttribute("bookings", bookings);
                req.getRequestDispatcher("/user/booking-history.jsp").forward(req, res);
                break;
            case "/user/booking-confirm":
                int bookingId = Integer.parseInt(req.getParameter("id"));
                Booking booking = bookingDAO.findById(bookingId);
                if (booking != null && booking.getUserId() == userId) {
                    List<Seat> bookedSeats = seatDAO.findByBooking(bookingId);
                    booking.setSeats(bookedSeats);
                    Payment payment = paymentDAO.findByBooking(bookingId);
                    String seatLabels = bookedSeats.stream()
                        .map(Seat::getSeatLabel).collect(Collectors.joining(", "));
                    String qrData = QRCodeUtil.buildBookingQRData(booking.getBookingCode(),
                        booking.getMovieTitle(), booking.getTheatreName(),
                        booking.getShowDate(), booking.getShowTime(), seatLabels);
                    String qrUrl = QRCodeUtil.getQRCodeUrl(qrData, 200);
                    req.setAttribute("booking", booking);
                    req.setAttribute("payment", payment);
                    req.setAttribute("seatLabels", seatLabels);
                    req.setAttribute("qrUrl", qrUrl);
                }
                req.getRequestDispatcher("/user/booking-confirmation.jsp").forward(req, res);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("book".equals(action)) {
            processBooking(req, res);
        } else if ("applyCoupon".equals(action)) {
            applyCoupon(req, res);
        }
    }

    private void processBooking(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int userId = (int) req.getSession().getAttribute("userId");
        int showId = Integer.parseInt(req.getParameter("showId"));
        String[] seatIds = req.getParameterValues("seatIds");
        String paymentMethod = req.getParameter("paymentMethod");
        String cardLastFour = req.getParameter("cardLastFour");
        String couponCode = req.getParameter("couponCode");

        if (seatIds == null || seatIds.length == 0) {
            res.sendRedirect(req.getContextPath() + "/user/seats?showId=" + showId + "&error=noseats");
            return;
        }

        // Book seats and calculate total
        double subtotal = 0;
        List<Integer> bookedSeatIds = new ArrayList<>();
        for (String seatIdStr : seatIds) {
            int seatId = Integer.parseInt(seatIdStr);
            Seat seat = seatDAO.findById(seatId);
            if (seat != null && !seat.isBooked()) {
                if (seatDAO.bookSeat(seatId)) {
                    subtotal += seat.getPrice();
                    bookedSeatIds.add(seatId);
                }
            }
        }

        if (bookedSeatIds.isEmpty()) {
            res.sendRedirect(req.getContextPath() + "/user/seats?showId=" + showId + "&error=unavailable");
            return;
        }

        // Apply coupon
        double discount = 0;
        Integer couponId = null;
        if (couponCode != null && !couponCode.isEmpty()) {
            Coupon coupon = couponDAO.findByCode(couponCode);
            if (coupon != null && coupon.isValid()) {
                discount = coupon.calculateDiscount(subtotal);
                couponId = coupon.getCouponId();
                couponDAO.incrementUsage(couponId);
            }
        }

        double totalAmount = subtotal - discount;

        // Generate booking code
        String bookingCode = "BK" + System.currentTimeMillis();

        Booking booking = new Booking();
        booking.setBookingCode(bookingCode);
        booking.setUserId(userId);
        booking.setShowId(showId);
        booking.setTotalSeats(bookedSeatIds.size());
        booking.setSubtotal(subtotal);
        booking.setDiscount(discount);
        booking.setTotalAmount(totalAmount);
        booking.setCouponId(couponId);
        booking.setStatus("CONFIRMED");

        int bookingId = bookingDAO.insert(booking);
        if (bookingId > 0) {
            // Link seats to booking
            for (int seatId : bookedSeatIds) {
                bookingDAO.addBookingSeat(bookingId, seatId);
            }
            // Update available seats
            showDAO.updateAvailableSeats(showId, bookedSeatIds.size());

            // Create payment
            Payment payment = new Payment();
            payment.setBookingId(bookingId);
            payment.setAmount(totalAmount);
            payment.setPaymentMethod(paymentMethod != null ? paymentMethod : "CREDIT_CARD");
            payment.setCardLastFour(cardLastFour);
            payment.setTransactionId("TXN" + System.currentTimeMillis());
            payment.setStatus("SUCCESS");
            paymentDAO.insert(payment);

            // Create notification
            Notification notif = new Notification();
            notif.setUserId(userId);
            notif.setTitle("Booking Confirmed!");
            notif.setMessage("Your booking " + bookingCode + " has been confirmed.");
            notif.setType("BOOKING");
            notificationDAO.insert(notif);

            res.sendRedirect(req.getContextPath() + "/user/booking-confirm?id=" + bookingId);
        } else {
            // Release seats on failure
            for (int seatId : bookedSeatIds) {
                seatDAO.releaseSeat(seatId);
            }
            res.sendRedirect(req.getContextPath() + "/user/seats?showId=" + showId + "&error=failed");
        }
    }

    private void applyCoupon(HttpServletRequest req, HttpServletResponse res) throws IOException {
        res.setContentType("application/json");
        PrintWriter out = res.getWriter();
        String code = req.getParameter("couponCode");
        double subtotal = Double.parseDouble(req.getParameter("subtotal"));

        Coupon coupon = couponDAO.findByCode(code);
        if (coupon != null && coupon.isValid()) {
            double discount = coupon.calculateDiscount(subtotal);
            out.printf("{\"success\":true,\"discount\":%.2f,\"total\":%.2f,\"description\":\"%s\"}", discount, subtotal - discount, coupon.getDescription());
        } else {
            out.print("{\"success\":false,\"message\":\"Invalid or expired coupon code\"}");
        }
    }
}

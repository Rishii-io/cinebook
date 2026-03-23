package com.moviebooking.dao.impl;

import com.moviebooking.dao.BookingDAO;
import com.moviebooking.model.Booking;
import com.moviebooking.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAOImpl implements BookingDAO {
    private Booking mapRow(ResultSet rs) throws SQLException {
        Booking b = new Booking();
        b.setBookingId(rs.getInt("booking_id"));
        b.setBookingCode(rs.getString("booking_code"));
        b.setUserId(rs.getInt("user_id"));
        b.setShowId(rs.getInt("show_id"));
        b.setTotalSeats(rs.getInt("total_seats"));
        b.setSubtotal(rs.getDouble("subtotal"));
        b.setDiscount(rs.getDouble("discount"));
        b.setTotalAmount(rs.getDouble("total_amount"));
        b.setCouponId(rs.getObject("coupon_id") != null ? rs.getInt("coupon_id") : null);
        b.setStatus(rs.getString("status"));
        b.setQrCodePath(rs.getString("qr_code_path"));
        b.setBookingDate(rs.getTimestamp("booking_date"));
        try { b.setMovieTitle(rs.getString("movie_title")); } catch (SQLException ignored) {}
        try { b.setMoviePoster(rs.getString("poster_url")); } catch (SQLException ignored) {}
        try { b.setTheatreName(rs.getString("theatre_name")); } catch (SQLException ignored) {}
        try { b.setShowDate(rs.getString("show_date_str")); } catch (SQLException ignored) {}
        try { b.setShowTime(rs.getString("show_time_str")); } catch (SQLException ignored) {}
        try { b.setUserName(rs.getString("user_name")); } catch (SQLException ignored) {}
        try { b.setUserEmail(rs.getString("user_email")); } catch (SQLException ignored) {}
        return b;
    }

    private static final String JOIN_SQL = "SELECT b.*, m.title as movie_title, m.poster_url, t.name as theatre_name, " +
            "DATE_FORMAT(s.show_date,'%d %b %Y') as show_date_str, DATE_FORMAT(s.show_time,'%h:%i %p') as show_time_str, " +
            "u.full_name as user_name, u.email as user_email " +
            "FROM bookings b JOIN shows s ON b.show_id=s.show_id JOIN movies m ON s.movie_id=m.movie_id " +
            "JOIN theatres t ON s.theatre_id=t.theatre_id JOIN users u ON b.user_id=u.user_id";

    @Override
    public Booking findById(int bookingId) {
        String sql = JOIN_SQL + " WHERE b.booking_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    @Override
    public Booking findByCode(String bookingCode) {
        String sql = JOIN_SQL + " WHERE b.booking_code=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, bookingCode);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    @Override
    public List<Booking> findByUser(int userId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = JOIN_SQL + " WHERE b.user_id=? ORDER BY b.booking_date DESC";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) bookings.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return bookings;
    }

    @Override
    public List<Booking> findAll() {
        List<Booking> bookings = new ArrayList<>();
        String sql = JOIN_SQL + " ORDER BY b.booking_date DESC";
        try (Connection conn = DBConnection.getInstance().getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) bookings.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return bookings;
    }

    @Override
    public List<Booking> findRecent(int limit) {
        List<Booking> bookings = new ArrayList<>();
        String sql = JOIN_SQL + " ORDER BY b.booking_date DESC LIMIT ?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) bookings.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return bookings;
    }

    @Override
    public int insert(Booking booking) {
        String sql = "INSERT INTO bookings (booking_code, user_id, show_id, total_seats, subtotal, discount, total_amount, coupon_id, status) VALUES (?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, booking.getBookingCode());
            ps.setInt(2, booking.getUserId());
            ps.setInt(3, booking.getShowId());
            ps.setInt(4, booking.getTotalSeats());
            ps.setDouble(5, booking.getSubtotal());
            ps.setDouble(6, booking.getDiscount());
            ps.setDouble(7, booking.getTotalAmount());
            if (booking.getCouponId() != null) ps.setInt(8, booking.getCouponId());
            else ps.setNull(8, Types.INTEGER);
            ps.setString(9, booking.getStatus());
            int rows = ps.executeUpdate();
            if (rows > 0) {
                ResultSet keys = ps.getGeneratedKeys();
                if (keys.next()) {
                    booking.setBookingId(keys.getInt(1));
                    return keys.getInt(1);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    @Override
    public boolean updateStatus(int bookingId, String status) {
        String sql = "UPDATE bookings SET status=? WHERE booking_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, bookingId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean updateQRCode(int bookingId, String qrCodePath) {
        String sql = "UPDATE bookings SET qr_code_path=? WHERE booking_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, qrCodePath);
            ps.setInt(2, bookingId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean addBookingSeat(int bookingId, int seatId) {
        String sql = "INSERT INTO booking_seats (booking_id, seat_id) VALUES (?,?)";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            ps.setInt(2, seatId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public int getTotalCount() {
        String sql = "SELECT COUNT(*) FROM bookings";
        try (Connection conn = DBConnection.getInstance().getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    @Override
    public double getTotalRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount),0) FROM bookings WHERE status IN ('CONFIRMED','COMPLETED')";
        try (Connection conn = DBConnection.getInstance().getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}

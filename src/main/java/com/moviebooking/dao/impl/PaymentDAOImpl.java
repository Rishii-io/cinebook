package com.moviebooking.dao.impl;

import com.moviebooking.dao.PaymentDAO;
import com.moviebooking.model.Payment;
import com.moviebooking.util.DBConnection;
import java.sql.*;

public class PaymentDAOImpl implements PaymentDAO {
    @Override
    public Payment findByBooking(int bookingId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM payments WHERE booking_id=?")) {
            ps.setInt(1, bookingId); ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Payment p = new Payment();
                p.setPaymentId(rs.getInt("payment_id")); p.setBookingId(rs.getInt("booking_id"));
                p.setAmount(rs.getDouble("amount")); p.setPaymentMethod(rs.getString("payment_method"));
                p.setCardLastFour(rs.getString("card_last_four")); p.setTransactionId(rs.getString("transaction_id"));
                p.setStatus(rs.getString("status")); p.setPaymentDate(rs.getTimestamp("payment_date"));
                return p;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    @Override
    public boolean insert(Payment p) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("INSERT INTO payments (booking_id,amount,payment_method,card_last_four,transaction_id,status) VALUES(?,?,?,?,?,?)")) {
            ps.setInt(1, p.getBookingId()); ps.setDouble(2, p.getAmount());
            ps.setString(3, p.getPaymentMethod()); ps.setString(4, p.getCardLastFour());
            ps.setString(5, p.getTransactionId()); ps.setString(6, p.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override
    public boolean updateStatus(int paymentId, String status) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE payments SET status=? WHERE payment_id=?")) {
            ps.setString(1, status); ps.setInt(2, paymentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
}

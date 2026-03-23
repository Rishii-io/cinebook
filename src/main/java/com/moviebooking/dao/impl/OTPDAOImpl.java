package com.moviebooking.dao.impl;

import com.moviebooking.dao.OTPDAO;
import com.moviebooking.model.OTPVerification;
import com.moviebooking.util.DBConnection;
import java.sql.*;

public class OTPDAOImpl implements OTPDAO {
    @Override public boolean insert(OTPVerification o) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("INSERT INTO otp_verification (email,otp_code,purpose,expires_at) VALUES(?,?,?,?)")) {
            ps.setString(1, o.getEmail()); ps.setString(2, o.getOtpCode());
            ps.setString(3, o.getPurpose()); ps.setTimestamp(4, o.getExpiresAt());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public OTPVerification findLatest(String email, String purpose) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM otp_verification WHERE email=? AND purpose=? AND is_verified=FALSE ORDER BY created_at DESC LIMIT 1")) {
            ps.setString(1, email); ps.setString(2, purpose); ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                OTPVerification o = new OTPVerification();
                o.setOtpId(rs.getInt("otp_id")); o.setEmail(rs.getString("email"));
                o.setOtpCode(rs.getString("otp_code")); o.setPurpose(rs.getString("purpose"));
                o.setVerified(rs.getBoolean("is_verified")); o.setExpiresAt(rs.getTimestamp("expires_at"));
                o.setCreatedAt(rs.getTimestamp("created_at"));
                return o;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    @Override public boolean markVerified(int otpId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE otp_verification SET is_verified=TRUE WHERE otp_id=?")) {
            ps.setInt(1, otpId); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public boolean deleteExpired() {
        try (Connection c = DBConnection.getInstance().getConnection();
             Statement s = c.createStatement()) {
            s.executeUpdate("DELETE FROM otp_verification WHERE expires_at < NOW()"); return true;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
}

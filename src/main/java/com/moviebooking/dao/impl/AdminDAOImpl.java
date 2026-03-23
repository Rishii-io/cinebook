package com.moviebooking.dao.impl;

import com.moviebooking.dao.AdminDAO;
import com.moviebooking.model.Admin;
import com.moviebooking.util.DBConnection;
import java.sql.*;

public class AdminDAOImpl implements AdminDAO {
    @Override public Admin findById(int adminId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM admins WHERE admin_id=?")) {
            ps.setInt(1, adminId); ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    @Override public Admin findByEmail(String email) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM admins WHERE email=?")) {
            ps.setString(1, email); ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    private Admin mapRow(ResultSet rs) throws SQLException {
        Admin a = new Admin();
        a.setAdminId(rs.getInt("admin_id")); a.setFullName(rs.getString("full_name"));
        a.setEmail(rs.getString("email")); a.setPasswordHash(rs.getString("password_hash"));
        a.setPasswordSalt(rs.getString("password_salt")); a.setRole(rs.getString("role"));
        a.setCreatedAt(rs.getTimestamp("created_at"));
        return a;
    }
}

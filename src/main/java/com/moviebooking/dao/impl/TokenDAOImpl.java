package com.moviebooking.dao.impl;

import com.moviebooking.dao.TokenDAO;
import com.moviebooking.model.Token;
import com.moviebooking.util.DBConnection;
import java.sql.*;

public class TokenDAOImpl implements TokenDAO {
    @Override public boolean insert(Token t) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("INSERT INTO tokens (user_id,admin_id,token_value,token_type,expires_at) VALUES(?,?,?,?,?)")) {
            if (t.getUserId() != null) ps.setInt(1, t.getUserId()); else ps.setNull(1, Types.INTEGER);
            if (t.getAdminId() != null) ps.setInt(2, t.getAdminId()); else ps.setNull(2, Types.INTEGER);
            ps.setString(3, t.getTokenValue()); ps.setString(4, t.getTokenType());
            ps.setTimestamp(5, t.getExpiresAt());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public Token findByValue(String tokenValue) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM tokens WHERE token_value=? AND is_active=TRUE")) {
            ps.setString(1, tokenValue); ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Token t = new Token();
                t.setTokenId(rs.getInt("token_id")); t.setUserId(rs.getObject("user_id") != null ? rs.getInt("user_id") : null);
                t.setAdminId(rs.getObject("admin_id") != null ? rs.getInt("admin_id") : null);
                t.setTokenValue(rs.getString("token_value")); t.setTokenType(rs.getString("token_type"));
                t.setExpiresAt(rs.getTimestamp("expires_at")); t.setActive(rs.getBoolean("is_active"));
                t.setCreatedAt(rs.getTimestamp("created_at"));
                return t;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    @Override public boolean deactivate(String tokenValue) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE tokens SET is_active=FALSE WHERE token_value=?")) {
            ps.setString(1, tokenValue); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public boolean deactivateAllForUser(int userId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE tokens SET is_active=FALSE WHERE user_id=?")) {
            ps.setInt(1, userId); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public boolean deleteExpired() {
        try (Connection c = DBConnection.getInstance().getConnection()) {
            c.createStatement().executeUpdate("DELETE FROM tokens WHERE expires_at < NOW()"); return true;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
}

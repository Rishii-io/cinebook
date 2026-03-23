package com.moviebooking.dao.impl;

import com.moviebooking.dao.CouponDAO;
import com.moviebooking.model.Coupon;
import com.moviebooking.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CouponDAOImpl implements CouponDAO {
    private Coupon mapRow(ResultSet rs) throws SQLException {
        Coupon c = new Coupon();
        c.setCouponId(rs.getInt("coupon_id")); c.setCode(rs.getString("code"));
        c.setDescription(rs.getString("description")); c.setDiscountPercent(rs.getDouble("discount_percent"));
        c.setDiscountAmount(rs.getDouble("discount_amount")); c.setMinOrderAmount(rs.getDouble("min_order_amount"));
        c.setMaxDiscount(rs.getDouble("max_discount")); c.setUsageLimit(rs.getInt("usage_limit"));
        c.setTimesUsed(rs.getInt("times_used")); c.setExpiryDate(rs.getTimestamp("expiry_date"));
        c.setActive(rs.getBoolean("is_active")); c.setCreatedAt(rs.getTimestamp("created_at"));
        return c;
    }
    @Override public Coupon findById(int id) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM coupons WHERE coupon_id=?")) {
            ps.setInt(1, id); ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    @Override public Coupon findByCode(String code) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM coupons WHERE code=?")) {
            ps.setString(1, code); ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    @Override public List<Coupon> findAll() {
        List<Coupon> list = new ArrayList<>();
        try (Connection c = DBConnection.getInstance().getConnection();
             ResultSet rs = c.createStatement().executeQuery("SELECT * FROM coupons ORDER BY created_at DESC")) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
    @Override public List<Coupon> findActive() {
        List<Coupon> list = new ArrayList<>();
        try (Connection c = DBConnection.getInstance().getConnection();
             ResultSet rs = c.createStatement().executeQuery("SELECT * FROM coupons WHERE is_active=TRUE AND expiry_date>NOW() AND times_used<usage_limit")) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
    @Override public boolean insert(Coupon cp) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("INSERT INTO coupons (code,description,discount_percent,discount_amount,min_order_amount,max_discount,usage_limit,expiry_date) VALUES(?,?,?,?,?,?,?,?)")) {
            ps.setString(1, cp.getCode()); ps.setString(2, cp.getDescription());
            ps.setDouble(3, cp.getDiscountPercent()); ps.setDouble(4, cp.getDiscountAmount());
            ps.setDouble(5, cp.getMinOrderAmount()); ps.setDouble(6, cp.getMaxDiscount());
            ps.setInt(7, cp.getUsageLimit()); ps.setTimestamp(8, cp.getExpiryDate());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public boolean update(Coupon cp) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE coupons SET code=?,description=?,discount_percent=?,discount_amount=?,min_order_amount=?,max_discount=?,usage_limit=?,expiry_date=?,is_active=? WHERE coupon_id=?")) {
            ps.setString(1, cp.getCode()); ps.setString(2, cp.getDescription());
            ps.setDouble(3, cp.getDiscountPercent()); ps.setDouble(4, cp.getDiscountAmount());
            ps.setDouble(5, cp.getMinOrderAmount()); ps.setDouble(6, cp.getMaxDiscount());
            ps.setInt(7, cp.getUsageLimit()); ps.setTimestamp(8, cp.getExpiryDate());
            ps.setBoolean(9, cp.isActive()); ps.setInt(10, cp.getCouponId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public boolean delete(int id) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM coupons WHERE coupon_id=?")) {
            ps.setInt(1, id); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public boolean incrementUsage(int id) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE coupons SET times_used=times_used+1 WHERE coupon_id=?")) {
            ps.setInt(1, id); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
}

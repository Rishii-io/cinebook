package com.moviebooking.dao.impl;

import com.moviebooking.dao.ReviewDAO;
import com.moviebooking.model.Review;
import com.moviebooking.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReviewDAOImpl implements ReviewDAO {
    private Review mapRow(ResultSet rs) throws SQLException {
        Review r = new Review();
        r.setReviewId(rs.getInt("review_id")); r.setUserId(rs.getInt("user_id"));
        r.setMovieId(rs.getInt("movie_id")); r.setRating(rs.getInt("rating"));
        r.setComment(rs.getString("comment")); r.setCreatedAt(rs.getTimestamp("created_at"));
        try { r.setUserName(rs.getString("full_name")); } catch (SQLException ignored) {}
        try { r.setUserImage(rs.getString("profile_image")); } catch (SQLException ignored) {}
        try { r.setMovieTitle(rs.getString("title")); } catch (SQLException ignored) {}
        return r;
    }
    @Override public List<Review> findByMovie(int movieId) {
        List<Review> list = new ArrayList<>();
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT r.*, u.full_name, u.profile_image FROM reviews r JOIN users u ON r.user_id=u.user_id WHERE r.movie_id=? ORDER BY r.created_at DESC")) {
            ps.setInt(1, movieId); ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
    @Override public List<Review> findAll() {
        List<Review> list = new ArrayList<>();
        try (Connection c = DBConnection.getInstance().getConnection();
             ResultSet rs = c.createStatement().executeQuery("SELECT r.*, u.full_name, u.profile_image, m.title FROM reviews r JOIN users u ON r.user_id=u.user_id JOIN movies m ON r.movie_id=m.movie_id ORDER BY r.created_at DESC")) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
    @Override public Review findByUserAndMovie(int userId, int movieId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT r.*, u.full_name, u.profile_image FROM reviews r JOIN users u ON r.user_id=u.user_id WHERE r.user_id=? AND r.movie_id=?")) {
            ps.setInt(1, userId); ps.setInt(2, movieId); ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    @Override public boolean insert(Review r) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("INSERT INTO reviews (user_id,movie_id,rating,comment) VALUES(?,?,?,?)")) {
            ps.setInt(1, r.getUserId()); ps.setInt(2, r.getMovieId());
            ps.setInt(3, r.getRating()); ps.setString(4, r.getComment());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public boolean delete(int reviewId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM reviews WHERE review_id=?")) {
            ps.setInt(1, reviewId); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    @Override public double getAverageRating(int movieId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT AVG(rating) FROM reviews WHERE movie_id=?")) {
            ps.setInt(1, movieId); ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}

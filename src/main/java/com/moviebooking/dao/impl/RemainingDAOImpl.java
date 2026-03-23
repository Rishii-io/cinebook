package com.moviebooking.dao.impl;

import com.moviebooking.dao.*;
import com.moviebooking.model.*;
import com.moviebooking.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RemainingDAOImpl {
    // Theatre DAO
    public static class TheatreDAOImpl implements TheatreDAO {
        @Override public Theatre findById(int id) {
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("SELECT * FROM theatres WHERE theatre_id=?")) {
                ps.setInt(1, id); ResultSet rs = ps.executeQuery();
                if (rs.next()) { Theatre t = new Theatre(); t.setTheatreId(rs.getInt("theatre_id")); t.setName(rs.getString("name")); t.setLocation(rs.getString("location")); t.setCity(rs.getString("city")); t.setTotalSeats(rs.getInt("total_seats")); t.setActive(rs.getBoolean("is_active")); return t; }
            } catch (SQLException e) { e.printStackTrace(); }
            return null;
        }
        @Override public List<Theatre> findAll() {
            List<Theatre> list = new ArrayList<>();
            try (Connection c = DBConnection.getInstance().getConnection();
                 ResultSet rs = c.createStatement().executeQuery("SELECT * FROM theatres WHERE is_active=TRUE")) {
                while (rs.next()) { Theatre t = new Theatre(); t.setTheatreId(rs.getInt("theatre_id")); t.setName(rs.getString("name")); t.setLocation(rs.getString("location")); t.setCity(rs.getString("city")); t.setTotalSeats(rs.getInt("total_seats")); t.setActive(rs.getBoolean("is_active")); list.add(t); }
            } catch (SQLException e) { e.printStackTrace(); }
            return list;
        }
    }

    // Category DAO
    public static class CategoryDAOImpl implements CategoryDAO {
        @Override public Category findById(int id) {
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("SELECT * FROM categories WHERE category_id=?")) {
                ps.setInt(1, id); ResultSet rs = ps.executeQuery();
                if (rs.next()) { Category cat = new Category(); cat.setCategoryId(rs.getInt("category_id")); cat.setName(rs.getString("name")); cat.setDescription(rs.getString("description")); cat.setIcon(rs.getString("icon")); return cat; }
            } catch (SQLException e) { e.printStackTrace(); }
            return null;
        }
        @Override public List<Category> findAll() {
            List<Category> list = new ArrayList<>();
            try (Connection c = DBConnection.getInstance().getConnection();
                 ResultSet rs = c.createStatement().executeQuery("SELECT * FROM categories ORDER BY name")) {
                while (rs.next()) { Category cat = new Category(); cat.setCategoryId(rs.getInt("category_id")); cat.setName(rs.getString("name")); cat.setDescription(rs.getString("description")); cat.setIcon(rs.getString("icon")); list.add(cat); }
            } catch (SQLException e) { e.printStackTrace(); }
            return list;
        }
    }

    // Notification DAO
    public static class NotificationDAOImpl implements NotificationDAO {
        @Override public List<Notification> findByUser(int userId) {
            List<Notification> list = new ArrayList<>();
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("SELECT * FROM notifications WHERE user_id=? ORDER BY created_at DESC")) {
                ps.setInt(1, userId); ResultSet rs = ps.executeQuery();
                while (rs.next()) { Notification n = new Notification(); n.setNotificationId(rs.getInt("notification_id")); n.setUserId(rs.getInt("user_id")); n.setTitle(rs.getString("title")); n.setMessage(rs.getString("message")); n.setType(rs.getString("type")); n.setRead(rs.getBoolean("is_read")); n.setCreatedAt(rs.getTimestamp("created_at")); list.add(n); }
            } catch (SQLException e) { e.printStackTrace(); }
            return list;
        }
        @Override public int getUnreadCount(int userId) {
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) FROM notifications WHERE user_id=? AND is_read=FALSE")) {
                ps.setInt(1, userId); ResultSet rs = ps.executeQuery();
                if (rs.next()) return rs.getInt(1);
            } catch (SQLException e) { e.printStackTrace(); }
            return 0;
        }
        @Override public boolean insert(Notification n) {
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("INSERT INTO notifications (user_id,title,message,type) VALUES(?,?,?,?)")) {
                ps.setInt(1, n.getUserId()); ps.setString(2, n.getTitle()); ps.setString(3, n.getMessage()); ps.setString(4, n.getType());
                return ps.executeUpdate() > 0;
            } catch (SQLException e) { e.printStackTrace(); }
            return false;
        }
        @Override public boolean markAsRead(int notificationId) {
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("UPDATE notifications SET is_read=TRUE WHERE notification_id=?")) {
                ps.setInt(1, notificationId); return ps.executeUpdate() > 0;
            } catch (SQLException e) { e.printStackTrace(); }
            return false;
        }
        @Override public boolean markAllAsRead(int userId) {
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("UPDATE notifications SET is_read=TRUE WHERE user_id=?")) {
                ps.setInt(1, userId); return ps.executeUpdate() > 0;
            } catch (SQLException e) { e.printStackTrace(); }
            return false;
        }
    }

    // Wishlist DAO
    public static class WishlistDAOImpl implements WishlistDAO {
        @Override public List<Movie> findByUser(int userId) {
            List<Movie> list = new ArrayList<>();
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("SELECT m.* FROM movies m JOIN wishlist w ON m.movie_id=w.movie_id WHERE w.user_id=? ORDER BY w.added_at DESC")) {
                ps.setInt(1, userId); ResultSet rs = ps.executeQuery();
                while (rs.next()) { Movie m = new Movie(); m.setMovieId(rs.getInt("movie_id")); m.setTitle(rs.getString("title")); m.setDescription(rs.getString("description")); m.setGenre(rs.getString("genre")); m.setLanguage(rs.getString("language")); m.setDurationMinutes(rs.getInt("duration_minutes")); m.setPosterUrl(rs.getString("poster_url")); m.setRating(rs.getDouble("rating")); list.add(m); }
            } catch (SQLException e) { e.printStackTrace(); }
            return list;
        }
        @Override public boolean add(int userId, int movieId) {
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("INSERT IGNORE INTO wishlist (user_id,movie_id) VALUES(?,?)")) {
                ps.setInt(1, userId); ps.setInt(2, movieId); return ps.executeUpdate() > 0;
            } catch (SQLException e) { e.printStackTrace(); }
            return false;
        }
        @Override public boolean remove(int userId, int movieId) {
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("DELETE FROM wishlist WHERE user_id=? AND movie_id=?")) {
                ps.setInt(1, userId); ps.setInt(2, movieId); return ps.executeUpdate() > 0;
            } catch (SQLException e) { e.printStackTrace(); }
            return false;
        }
        @Override public boolean exists(int userId, int movieId) {
            try (Connection c = DBConnection.getInstance().getConnection();
                 PreparedStatement ps = c.prepareStatement("SELECT 1 FROM wishlist WHERE user_id=? AND movie_id=?")) {
                ps.setInt(1, userId); ps.setInt(2, movieId); return ps.executeQuery().next();
            } catch (SQLException e) { e.printStackTrace(); }
            return false;
        }
    }
}

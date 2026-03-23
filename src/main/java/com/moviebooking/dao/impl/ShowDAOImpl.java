package com.moviebooking.dao.impl;

import com.moviebooking.dao.ShowDAO;
import com.moviebooking.model.Show;
import com.moviebooking.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ShowDAOImpl implements ShowDAO {
    private Show mapRow(ResultSet rs) throws SQLException {
        Show s = new Show();
        s.setShowId(rs.getInt("show_id"));
        s.setMovieId(rs.getInt("movie_id"));
        s.setTheatreId(rs.getInt("theatre_id"));
        s.setShowDate(rs.getDate("show_date"));
        s.setShowTime(rs.getTime("show_time"));
        s.setBasePrice(rs.getDouble("base_price"));
        s.setAvailableSeats(rs.getInt("available_seats"));
        s.setActive(rs.getBoolean("is_active"));
        try { s.setMovieTitle(rs.getString("movie_title")); } catch (SQLException ignored) {}
        try { s.setTheatreName(rs.getString("theatre_name")); } catch (SQLException ignored) {}
        try { s.setTheatreCity(rs.getString("city")); } catch (SQLException ignored) {}
        return s;
    }

    @Override
    public Show findById(int showId) {
        String sql = "SELECT s.*, m.title as movie_title, t.name as theatre_name, t.city FROM shows s JOIN movies m ON s.movie_id=m.movie_id JOIN theatres t ON s.theatre_id=t.theatre_id WHERE s.show_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    @Override
    public List<Show> findByMovie(int movieId) {
        List<Show> shows = new ArrayList<>();
        String sql = "SELECT s.*, m.title as movie_title, t.name as theatre_name, t.city FROM shows s JOIN movies m ON s.movie_id=m.movie_id JOIN theatres t ON s.theatre_id=t.theatre_id WHERE s.movie_id=? AND s.is_active=TRUE AND s.show_date >= CURDATE() ORDER BY s.show_date, s.show_time";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) shows.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return shows;
    }

    @Override
    public List<Show> findByTheatre(int theatreId) {
        List<Show> shows = new ArrayList<>();
        String sql = "SELECT s.*, m.title as movie_title, t.name as theatre_name, t.city FROM shows s JOIN movies m ON s.movie_id=m.movie_id JOIN theatres t ON s.theatre_id=t.theatre_id WHERE s.theatre_id=? AND s.is_active=TRUE ORDER BY s.show_date, s.show_time";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, theatreId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) shows.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return shows;
    }

    @Override
    public List<Show> findAll() {
        List<Show> shows = new ArrayList<>();
        String sql = "SELECT s.*, m.title as movie_title, t.name as theatre_name, t.city FROM shows s JOIN movies m ON s.movie_id=m.movie_id JOIN theatres t ON s.theatre_id=t.theatre_id ORDER BY s.show_date DESC, s.show_time";
        try (Connection conn = DBConnection.getInstance().getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) shows.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return shows;
    }

    @Override
    public boolean insert(Show show) {
        String sql = "INSERT INTO shows (movie_id, theatre_id, show_date, show_time, base_price, available_seats) VALUES (?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, show.getMovieId());
            ps.setInt(2, show.getTheatreId());
            ps.setDate(3, show.getShowDate());
            ps.setTime(4, show.getShowTime());
            ps.setDouble(5, show.getBasePrice());
            ps.setInt(6, show.getAvailableSeats());
            int rows = ps.executeUpdate();
            if (rows > 0) {
                ResultSet keys = ps.getGeneratedKeys();
                if (keys.next()) show.setShowId(keys.getInt(1));
                return true;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean update(Show show) {
        String sql = "UPDATE shows SET movie_id=?, theatre_id=?, show_date=?, show_time=?, base_price=?, available_seats=?, is_active=? WHERE show_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, show.getMovieId());
            ps.setInt(2, show.getTheatreId());
            ps.setDate(3, show.getShowDate());
            ps.setTime(4, show.getShowTime());
            ps.setDouble(5, show.getBasePrice());
            ps.setInt(6, show.getAvailableSeats());
            ps.setBoolean(7, show.isActive());
            ps.setInt(8, show.getShowId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean delete(int showId) {
        String sql = "UPDATE shows SET is_active=FALSE WHERE show_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean updateAvailableSeats(int showId, int seatsBooked) {
        String sql = "UPDATE shows SET available_seats = available_seats - ? WHERE show_id=? AND available_seats >= ?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, seatsBooked);
            ps.setInt(2, showId);
            ps.setInt(3, seatsBooked);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
}

package com.moviebooking.dao.impl;

import com.moviebooking.dao.SeatDAO;
import com.moviebooking.model.Seat;
import com.moviebooking.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SeatDAOImpl implements SeatDAO {
    private Seat mapRow(ResultSet rs) throws SQLException {
        Seat s = new Seat();
        s.setSeatId(rs.getInt("seat_id"));
        s.setShowId(rs.getInt("show_id"));
        s.setSeatRow(rs.getString("seat_row"));
        s.setSeatNumber(rs.getInt("seat_number"));
        s.setSeatType(rs.getString("seat_type"));
        s.setPrice(rs.getDouble("price"));
        s.setBooked(rs.getBoolean("is_booked"));
        return s;
    }

    @Override
    public Seat findById(int seatId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM seats WHERE seat_id=?")) {
            ps.setInt(1, seatId); ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    @Override
    public List<Seat> findByShow(int showId) {
        List<Seat> list = new ArrayList<>();
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM seats WHERE show_id=? ORDER BY seat_row, seat_number")) {
            ps.setInt(1, showId); ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public boolean bookSeat(int seatId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE seats SET is_booked=TRUE WHERE seat_id=? AND is_booked=FALSE")) {
            ps.setInt(1, seatId); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean releaseSeat(int seatId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE seats SET is_booked=FALSE WHERE seat_id=?")) {
            ps.setInt(1, seatId); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public List<Seat> findByBooking(int bookingId) {
        List<Seat> list = new ArrayList<>();
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT s.* FROM seats s JOIN booking_seats bs ON s.seat_id=bs.seat_id WHERE bs.booking_id=?")) {
            ps.setInt(1, bookingId); ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public int getAvailableCount(int showId) {
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) FROM seats WHERE show_id=? AND is_booked=FALSE")) {
            ps.setInt(1, showId); ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    @Override
    public void generateSeatsForShow(int showId, double basePrice) {
        String sql = "INSERT INTO seats (show_id, seat_row, seat_number, seat_type, price, is_booked) VALUES (?,?,?,?,?,FALSE)";
        try (Connection c = DBConnection.getInstance().getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            // Rows A-J, 12 seats per row (same layout as seed data)
            for (char row = 'A'; row <= 'J'; row++) {
                String seatType;
                double price;
                if (row <= 'B') {
                    seatType = "VIP";
                    price = basePrice * 1.5;
                } else if (row <= 'E') {
                    seatType = "PREMIUM";
                    price = basePrice * 1.2;
                } else {
                    seatType = "REGULAR";
                    price = basePrice;
                }
                for (int num = 1; num <= 12; num++) {
                    ps.setInt(1, showId);
                    ps.setString(2, String.valueOf(row));
                    ps.setInt(3, num);
                    ps.setString(4, seatType);
                    ps.setDouble(5, price);
                    ps.addBatch();
                }
            }
            ps.executeBatch();
        } catch (SQLException e) { e.printStackTrace(); }
    }
}

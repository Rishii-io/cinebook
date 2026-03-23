package com.moviebooking.dao;

import com.moviebooking.model.Booking;
import java.util.List;

public interface BookingDAO {
    Booking findById(int bookingId);
    Booking findByCode(String bookingCode);
    List<Booking> findByUser(int userId);
    List<Booking> findAll();
    List<Booking> findRecent(int limit);
    int insert(Booking booking);
    boolean updateStatus(int bookingId, String status);
    boolean updateQRCode(int bookingId, String qrCodePath);
    boolean addBookingSeat(int bookingId, int seatId);
    int getTotalCount();
    double getTotalRevenue();
}

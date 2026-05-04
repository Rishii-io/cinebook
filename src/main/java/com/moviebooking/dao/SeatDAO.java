package com.moviebooking.dao;

import com.moviebooking.model.Seat;
import java.util.List;

public interface SeatDAO {
    Seat findById(int seatId);
    List<Seat> findByShow(int showId);
    boolean bookSeat(int seatId);
    boolean releaseSeat(int seatId);
    List<Seat> findByBooking(int bookingId);
    int getAvailableCount(int showId);
    void generateSeatsForShow(int showId, double basePrice);
}

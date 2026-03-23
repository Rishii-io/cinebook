package com.moviebooking.dao;

import com.moviebooking.model.Show;
import java.util.List;

public interface ShowDAO {
    Show findById(int showId);
    List<Show> findByMovie(int movieId);
    List<Show> findByTheatre(int theatreId);
    List<Show> findAll();
    boolean insert(Show show);
    boolean update(Show show);
    boolean delete(int showId);
    boolean updateAvailableSeats(int showId, int seatsBooked);
}

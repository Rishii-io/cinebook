package com.moviebooking.dao;

import com.moviebooking.model.Movie;
import java.util.List;

public interface WishlistDAO {
    List<Movie> findByUser(int userId);
    boolean add(int userId, int movieId);
    boolean remove(int userId, int movieId);
    boolean exists(int userId, int movieId);
}

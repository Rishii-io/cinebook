package com.moviebooking.dao;

import com.moviebooking.model.Review;
import java.util.List;

public interface ReviewDAO {
    List<Review> findByMovie(int movieId);
    List<Review> findAll();
    Review findByUserAndMovie(int userId, int movieId);
    boolean insert(Review review);
    boolean delete(int reviewId);
    double getAverageRating(int movieId);
}

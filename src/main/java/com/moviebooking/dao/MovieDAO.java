package com.moviebooking.dao;

import com.moviebooking.model.Movie;
import java.util.List;

public interface MovieDAO {
    Movie findById(int movieId);
    List<Movie> findAll();
    List<Movie> findTrending();
    List<Movie> findByCategory(int categoryId);
    List<Movie> search(String query);
    List<Movie> findByGenre(String genre);
    List<Movie> findByLanguage(String language);
    boolean insert(Movie movie);
    boolean update(Movie movie);
    boolean delete(int movieId);
    boolean toggleTrending(int movieId, boolean trending);
    void updateRating(int movieId);
    int getTotalCount();
}

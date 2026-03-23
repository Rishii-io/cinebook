package com.moviebooking.dao.impl;

import com.moviebooking.dao.MovieDAO;
import com.moviebooking.model.Movie;
import com.moviebooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class MovieDAOImpl implements MovieDAO {

    private Movie mapRow(ResultSet rs) throws SQLException {
        Movie m = new Movie();
        m.setMovieId(rs.getInt("movie_id"));
        m.setTitle(rs.getString("title"));
        m.setDescription(rs.getString("description"));
        m.setGenre(rs.getString("genre"));
        m.setLanguage(rs.getString("language"));
        m.setDurationMinutes(rs.getInt("duration_minutes"));
        m.setReleaseDate(rs.getDate("release_date"));
        m.setPosterUrl(rs.getString("poster_url"));
        m.setBannerUrl(rs.getString("banner_url"));
        m.setTrailerUrl(rs.getString("trailer_url"));
        m.setCastInfo(rs.getString("cast_info"));
        m.setDirector(rs.getString("director"));
        m.setRating(rs.getDouble("rating"));
        m.setTotalRatings(rs.getInt("total_ratings"));
        m.setCategoryId(rs.getInt("category_id"));
        m.setPriceMultiplier(rs.getDouble("price_multiplier"));
        m.setTrending(rs.getBoolean("is_trending"));
        m.setActive(rs.getBoolean("is_active"));
        m.setCreatedAt(rs.getTimestamp("created_at"));
        m.setUpdatedAt(rs.getTimestamp("updated_at"));
        try { m.setCategoryName(rs.getString("category_name")); } catch (SQLException ignored) {}
        return m;
    }

    @Override
    public Movie findById(int movieId) {
        String sql = "SELECT m.*, c.name as category_name FROM movies m LEFT JOIN categories c ON m.category_id=c.category_id WHERE m.movie_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    @Override
    public List<Movie> findAll() {
        List<Movie> movies = new ArrayList<>();
        String sql = "SELECT m.*, c.name as category_name FROM movies m LEFT JOIN categories c ON m.category_id=c.category_id WHERE m.is_active=TRUE ORDER BY m.created_at DESC";
        try (Connection conn = DBConnection.getInstance().getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) movies.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return movies;
    }

    @Override
    public List<Movie> findTrending() {
        // Using Stream API to filter trending movies
        return findAll().stream()
                .filter(Movie::isTrending)
                .sorted((a, b) -> Double.compare(b.getRating(), a.getRating()))
                .collect(Collectors.toList());
    }

    @Override
    public List<Movie> findByCategory(int categoryId) {
        return findAll().stream()
                .filter(m -> m.getCategoryId() == categoryId)
                .collect(Collectors.toList());
    }

    @Override
    public List<Movie> search(String query) {
        // Using Stream API for flexible search
        String q = query.toLowerCase();
        return findAll().stream()
                .filter(m -> m.getTitle().toLowerCase().contains(q)
                        || (m.getGenre() != null && m.getGenre().toLowerCase().contains(q))
                        || (m.getLanguage() != null && m.getLanguage().toLowerCase().contains(q))
                        || (m.getCastInfo() != null && m.getCastInfo().toLowerCase().contains(q))
                        || (m.getDirector() != null && m.getDirector().toLowerCase().contains(q)))
                .collect(Collectors.toList());
    }

    @Override
    public List<Movie> findByGenre(String genre) {
        return findAll().stream()
                .filter(m -> m.getGenre() != null && m.getGenre().toLowerCase().contains(genre.toLowerCase()))
                .collect(Collectors.toList());
    }

    @Override
    public List<Movie> findByLanguage(String language) {
        return findAll().stream()
                .filter(m -> m.getLanguage() != null && m.getLanguage().equalsIgnoreCase(language))
                .collect(Collectors.toList());
    }

    @Override
    public boolean insert(Movie movie) {
        String sql = "INSERT INTO movies (title, description, genre, language, duration_minutes, release_date, poster_url, banner_url, trailer_url, cast_info, director, category_id, price_multiplier, is_trending) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, movie.getTitle());
            ps.setString(2, movie.getDescription());
            ps.setString(3, movie.getGenre());
            ps.setString(4, movie.getLanguage());
            ps.setInt(5, movie.getDurationMinutes());
            ps.setDate(6, movie.getReleaseDate());
            ps.setString(7, movie.getPosterUrl());
            ps.setString(8, movie.getBannerUrl());
            ps.setString(9, movie.getTrailerUrl());
            ps.setString(10, movie.getCastInfo());
            ps.setString(11, movie.getDirector());
            ps.setInt(12, movie.getCategoryId());
            ps.setDouble(13, movie.getPriceMultiplier());
            ps.setBoolean(14, movie.isTrending());
            int rows = ps.executeUpdate();
            if (rows > 0) {
                ResultSet keys = ps.getGeneratedKeys();
                if (keys.next()) movie.setMovieId(keys.getInt(1));
                return true;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean update(Movie movie) {
        String sql = "UPDATE movies SET title=?, description=?, genre=?, language=?, duration_minutes=?, release_date=?, poster_url=?, banner_url=?, trailer_url=?, cast_info=?, director=?, category_id=?, price_multiplier=?, is_trending=? WHERE movie_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, movie.getTitle());
            ps.setString(2, movie.getDescription());
            ps.setString(3, movie.getGenre());
            ps.setString(4, movie.getLanguage());
            ps.setInt(5, movie.getDurationMinutes());
            ps.setDate(6, movie.getReleaseDate());
            ps.setString(7, movie.getPosterUrl());
            ps.setString(8, movie.getBannerUrl());
            ps.setString(9, movie.getTrailerUrl());
            ps.setString(10, movie.getCastInfo());
            ps.setString(11, movie.getDirector());
            ps.setInt(12, movie.getCategoryId());
            ps.setDouble(13, movie.getPriceMultiplier());
            ps.setBoolean(14, movie.isTrending());
            ps.setInt(15, movie.getMovieId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean delete(int movieId) {
        String sql = "UPDATE movies SET is_active=FALSE WHERE movie_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean toggleTrending(int movieId, boolean trending) {
        String sql = "UPDATE movies SET is_trending=? WHERE movie_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBoolean(1, trending);
            ps.setInt(2, movieId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public void updateRating(int movieId) {
        String sql = "UPDATE movies SET rating = (SELECT COALESCE(AVG(rating),0) FROM reviews WHERE movie_id=?), total_ratings = (SELECT COUNT(*) FROM reviews WHERE movie_id=?) WHERE movie_id=?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ps.setInt(2, movieId);
            ps.setInt(3, movieId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    @Override
    public int getTotalCount() {
        String sql = "SELECT COUNT(*) FROM movies WHERE is_active=TRUE";
        try (Connection conn = DBConnection.getInstance().getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}

package com.moviebooking.controller;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.*;
import java.util.stream.*;

@WebServlet(name = "MovieServlet", urlPatterns = {"/movies", "/movie"})
public class MovieServlet extends HttpServlet {
    private MovieDAO movieDAO;
    private ShowDAO showDAO;
    private ReviewDAO reviewDAO;
    private CategoryDAO categoryDAO;
    private WishlistDAO wishlistDAO;

    @Override
    public void init() {
        DAOFactory f = DAOFactory.getInstance();
        movieDAO = f.getMovieDAO(); showDAO = f.getShowDAO();
        reviewDAO = f.getReviewDAO(); categoryDAO = f.getCategoryDAO();
        wishlistDAO = f.getWishlistDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/movie".equals(path)) {
            showMovieDetail(req, res);
        } else {
            listMovies(req, res);
        }
    }

    private void listMovies(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String search = req.getParameter("search");
        String genre = req.getParameter("genre");
        String language = req.getParameter("language");
        String sort = req.getParameter("sort");
        String categoryStr = req.getParameter("category");

        List<Movie> movies;
        if (search != null && !search.trim().isEmpty()) {
            movies = movieDAO.search(search.trim());
        } else if (genre != null && !genre.isEmpty()) {
            movies = movieDAO.findByGenre(genre);
        } else if (language != null && !language.isEmpty()) {
            movies = movieDAO.findByLanguage(language);
        } else if (categoryStr != null && !categoryStr.isEmpty()) {
            movies = movieDAO.findByCategory(Integer.parseInt(categoryStr));
        } else {
            movies = movieDAO.findAll();
        }

        // Stream API - Sorting
        if (sort != null) {
            switch (sort) {
                case "rating_desc":
                    movies = movies.stream().sorted((a, b) -> Double.compare(b.getRating(), a.getRating())).collect(Collectors.toList());
                    break;
                case "rating_asc":
                    movies = movies.stream().sorted(Comparator.comparingDouble(Movie::getRating)).collect(Collectors.toList());
                    break;
                case "name_asc":
                    movies = movies.stream().sorted(Comparator.comparing(Movie::getTitle)).collect(Collectors.toList());
                    break;
                case "name_desc":
                    movies = movies.stream().sorted((a, b) -> b.getTitle().compareTo(a.getTitle())).collect(Collectors.toList());
                    break;
                case "newest":
                    movies = movies.stream().sorted((a, b) -> b.getReleaseDate().compareTo(a.getReleaseDate())).collect(Collectors.toList());
                    break;
            }
        }

        // Pagination
        int page = 1;
        try { page = Integer.parseInt(req.getParameter("page")); } catch (Exception ignored) {}
        int pageSize = 8;
        int totalPages = (int) Math.ceil((double) movies.size() / pageSize);
        int fromIndex = (page - 1) * pageSize;
        int toIndex = Math.min(fromIndex + pageSize, movies.size());
        List<Movie> pagedMovies = movies.subList(fromIndex, toIndex);

        // Get unique genres and languages using Stream API
        Set<String> genres = movieDAO.findAll().stream()
            .filter(m -> m.getGenre() != null)
            .flatMap(m -> Arrays.stream(m.getGenre().split(",")))
            .map(String::trim).collect(Collectors.toCollection(TreeSet::new));
        Set<String> languages = movieDAO.findAll().stream()
            .filter(m -> m.getLanguage() != null)
            .map(Movie::getLanguage).collect(Collectors.toCollection(TreeSet::new));

        req.setAttribute("movies", pagedMovies);
        req.setAttribute("totalMovies", movies.size());
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("genres", genres);
        req.setAttribute("languages", languages);
        req.setAttribute("categories", categoryDAO.findAll());
        req.setAttribute("search", search);
        req.setAttribute("selectedGenre", genre);
        req.setAttribute("selectedLanguage", language);
        req.setAttribute("selectedSort", sort);
        req.getRequestDispatcher("/user/movies.jsp").forward(req, res);
    }

    private void showMovieDetail(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int movieId = Integer.parseInt(req.getParameter("id"));
        Movie movie = movieDAO.findById(movieId);
        if (movie == null) { res.sendRedirect(req.getContextPath() + "/movies"); return; }

        List<Show> shows = showDAO.findByMovie(movieId);
        List<Review> reviews = reviewDAO.findByMovie(movieId);

        // Track recently viewed
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("userId") != null) {
            int userId = (int) session.getAttribute("userId");
            boolean inWishlist = wishlistDAO.exists(userId, movieId);
            req.setAttribute("inWishlist", inWishlist);
            // Save to recently viewed
            try (java.sql.Connection c = com.moviebooking.util.DBConnection.getInstance().getConnection();
                 java.sql.PreparedStatement ps = c.prepareStatement("INSERT INTO recently_viewed (user_id,movie_id) VALUES(?,?) ON DUPLICATE KEY UPDATE viewed_at=NOW()")) {
                ps.setInt(1, userId); ps.setInt(2, movieId); ps.executeUpdate();
            } catch (Exception ignored) {}
        }

        // Group shows by theatre using Stream API
        Map<String, List<Show>> showsByTheatre = shows.stream()
            .collect(Collectors.groupingBy(Show::getTheatreName));

        req.setAttribute("movie", movie);
        req.setAttribute("shows", shows);
        req.setAttribute("showsByTheatre", showsByTheatre);
        req.setAttribute("reviews", reviews);
        req.getRequestDispatcher("/user/movie-detail.jsp").forward(req, res);
    }
}

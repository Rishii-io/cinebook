package com.moviebooking.controller;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(name = "ReviewServlet", urlPatterns = {"/user/review"})
public class ReviewServlet extends HttpServlet {
    private ReviewDAO reviewDAO;
    private MovieDAO movieDAO;

    @Override
    public void init() {
        reviewDAO = DAOFactory.getInstance().getReviewDAO();
        movieDAO = DAOFactory.getInstance().getMovieDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int userId = (int) req.getSession().getAttribute("userId");
        int movieId = Integer.parseInt(req.getParameter("movieId"));
        int rating = Integer.parseInt(req.getParameter("rating"));
        String comment = req.getParameter("comment");

        // Check if already reviewed
        if (reviewDAO.findByUserAndMovie(userId, movieId) != null) {
            res.sendRedirect(req.getContextPath() + "/movie?id=" + movieId + "&error=alreadyreviewed");
            return;
        }

        Review review = new Review();
        review.setUserId(userId);
        review.setMovieId(movieId);
        review.setRating(rating);
        review.setComment(comment);

        if (reviewDAO.insert(review)) {
            movieDAO.updateRating(movieId);
        }
        res.sendRedirect(req.getContextPath() + "/movie?id=" + movieId + "&msg=reviewed");
    }
}

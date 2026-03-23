package com.moviebooking.controller.admin;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "AdminReviewServlet", urlPatterns = {"/admin/reviews", "/admin/review-delete"})
public class AdminReviewServlet extends HttpServlet {
    private ReviewDAO reviewDAO;
    private MovieDAO movieDAO;
    @Override public void init() {
        reviewDAO = DAOFactory.getInstance().getReviewDAO();
        movieDAO = DAOFactory.getInstance().getMovieDAO();
    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        if ("/admin/review-delete".equals(req.getServletPath())) {
            int reviewId = Integer.parseInt(req.getParameter("id"));
            int movieId = Integer.parseInt(req.getParameter("movieId"));
            reviewDAO.delete(reviewId);
            movieDAO.updateRating(movieId);
            res.sendRedirect(req.getContextPath() + "/admin/reviews?msg=deleted");
        } else {
            req.setAttribute("reviews", reviewDAO.findAll());
            req.getRequestDispatcher("/admin/reviews.jsp").forward(req, res);
        }
    }
}

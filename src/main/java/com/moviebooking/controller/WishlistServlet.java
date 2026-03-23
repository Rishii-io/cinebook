package com.moviebooking.controller;

import com.moviebooking.dao.WishlistDAO;
import com.moviebooking.dao.NotificationDAO;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(name = "WishlistServlet", urlPatterns = {"/user/wishlist"})
public class WishlistServlet extends HttpServlet {
    private WishlistDAO wishlistDAO;
    @Override public void init() { wishlistDAO = DAOFactory.getInstance().getWishlistDAO(); }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int userId = (int) req.getSession().getAttribute("userId");
        List<Movie> movies = wishlistDAO.findByUser(userId);
        req.setAttribute("wishlistMovies", movies);
        req.getRequestDispatcher("/user/wishlist.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int userId = (int) req.getSession().getAttribute("userId");
        int movieId = Integer.parseInt(req.getParameter("movieId"));
        String action = req.getParameter("action");
        res.setContentType("application/json");
        PrintWriter out = res.getWriter();
        if ("add".equals(action)) {
            wishlistDAO.add(userId, movieId);
            out.print("{\"success\":true,\"action\":\"added\"}");
        } else if ("remove".equals(action)) {
            wishlistDAO.remove(userId, movieId);
            out.print("{\"success\":true,\"action\":\"removed\"}");
        } else if ("toggle".equals(action)) {
            if (wishlistDAO.exists(userId, movieId)) {
                wishlistDAO.remove(userId, movieId);
                out.print("{\"success\":true,\"action\":\"removed\"}");
            } else {
                wishlistDAO.add(userId, movieId);
                out.print("{\"success\":true,\"action\":\"added\"}");
            }
        }
    }
}

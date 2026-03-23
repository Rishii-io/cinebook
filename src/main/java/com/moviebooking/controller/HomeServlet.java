package com.moviebooking.controller;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home", ""})
public class HomeServlet extends HttpServlet {
    private MovieDAO movieDAO;
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        movieDAO = DAOFactory.getInstance().getMovieDAO();
        categoryDAO = DAOFactory.getInstance().getCategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        List<Movie> trendingMovies = movieDAO.findTrending();
        List<Movie> allMovies = movieDAO.findAll();
        List<Category> categories = categoryDAO.findAll();

        req.setAttribute("trendingMovies", trendingMovies);
        req.setAttribute("allMovies", allMovies);
        req.setAttribute("categories", categories);
        req.getRequestDispatcher("/user/home.jsp").forward(req, res);
    }
}

package com.moviebooking.controller.admin;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet(name = "AdminMovieServlet", urlPatterns = {"/admin/movies", "/admin/movie-form", "/admin/movie-delete"})
public class AdminMovieServlet extends HttpServlet {
    private MovieDAO movieDAO;
    private CategoryDAO categoryDAO;
    @Override public void init() {
        movieDAO = DAOFactory.getInstance().getMovieDAO();
        categoryDAO = DAOFactory.getInstance().getCategoryDAO();
    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/admin/movies":
                req.setAttribute("movies", movieDAO.findAll());
                req.getRequestDispatcher("/admin/movies.jsp").forward(req, res);
                break;
            case "/admin/movie-form":
                String id = req.getParameter("id");
                if (id != null) req.setAttribute("movie", movieDAO.findById(Integer.parseInt(id)));
                req.setAttribute("categories", categoryDAO.findAll());
                req.getRequestDispatcher("/admin/movie-form.jsp").forward(req, res);
                break;
            case "/admin/movie-delete":
                movieDAO.delete(Integer.parseInt(req.getParameter("id")));
                res.sendRedirect(req.getContextPath() + "/admin/movies?msg=deleted");
                break;
        }
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        Movie m = new Movie();
        String id = req.getParameter("movieId");
        m.setTitle(req.getParameter("title"));
        m.setDescription(req.getParameter("description"));
        m.setGenre(req.getParameter("genre"));
        m.setLanguage(req.getParameter("language"));
        m.setDurationMinutes(Integer.parseInt(req.getParameter("duration")));
        m.setReleaseDate(Date.valueOf(req.getParameter("releaseDate")));
        m.setPosterUrl(req.getParameter("posterUrl"));
        m.setBannerUrl(req.getParameter("bannerUrl"));
        m.setTrailerUrl(req.getParameter("trailerUrl"));
        m.setCastInfo(req.getParameter("castInfo"));
        m.setDirector(req.getParameter("director"));
        m.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
        m.setPriceMultiplier(Double.parseDouble(req.getParameter("priceMultiplier")));
        m.setTrending("on".equals(req.getParameter("isTrending")));
        if (id != null && !id.isEmpty()) {
            m.setMovieId(Integer.parseInt(id));
            movieDAO.update(m);
        } else {
            movieDAO.insert(m);
        }
        res.sendRedirect(req.getContextPath() + "/admin/movies?msg=saved");
    }
}

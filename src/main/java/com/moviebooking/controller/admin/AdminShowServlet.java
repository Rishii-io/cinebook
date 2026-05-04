package com.moviebooking.controller.admin;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet(name = "AdminShowServlet", urlPatterns = {"/admin/shows", "/admin/show-form", "/admin/show-delete"})
public class AdminShowServlet extends HttpServlet {
    private ShowDAO showDAO; private MovieDAO movieDAO; private TheatreDAO theatreDAO;
    private SeatDAO seatDAO;
    @Override public void init() {
        DAOFactory f = DAOFactory.getInstance();
        showDAO = f.getShowDAO(); movieDAO = f.getMovieDAO(); theatreDAO = f.getTheatreDAO();
        seatDAO = f.getSeatDAO();
    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        switch (req.getServletPath()) {
            case "/admin/shows":
                req.setAttribute("shows", showDAO.findAll());
                req.getRequestDispatcher("/admin/shows.jsp").forward(req, res); break;
            case "/admin/show-form":
                String id = req.getParameter("id");
                if (id != null) req.setAttribute("show", showDAO.findById(Integer.parseInt(id)));
                req.setAttribute("movies", movieDAO.findAll());
                req.setAttribute("theatres", theatreDAO.findAll());
                req.getRequestDispatcher("/admin/show-form.jsp").forward(req, res); break;
            case "/admin/show-delete":
                showDAO.delete(Integer.parseInt(req.getParameter("id")));
                res.sendRedirect(req.getContextPath() + "/admin/shows?msg=deleted"); break;
        }
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        Show s = new Show();
        String id = req.getParameter("showId");
        s.setMovieId(Integer.parseInt(req.getParameter("movieId")));
        s.setTheatreId(Integer.parseInt(req.getParameter("theatreId")));
        s.setShowDate(Date.valueOf(req.getParameter("showDate")));
        s.setShowTime(Time.valueOf(req.getParameter("showTime") + ":00"));
        s.setBasePrice(Double.parseDouble(req.getParameter("basePrice")));
        s.setAvailableSeats(Integer.parseInt(req.getParameter("availableSeats")));
        if (id != null && !id.isEmpty()) {
            s.setShowId(Integer.parseInt(id)); s.setActive(true); showDAO.update(s);
        } else {
            showDAO.insert(s);
            // Auto-generate seats for the new show (rows A-J, 12 per row = 120 seats)
            seatDAO.generateSeatsForShow(s.getShowId(), s.getBasePrice());
        }
        res.sendRedirect(req.getContextPath() + "/admin/shows?msg=saved");
    }
}

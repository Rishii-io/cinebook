package com.moviebooking.controller.admin;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;
import java.util.stream.*;

@WebServlet(name = "AdminBookingServlet", urlPatterns = {"/admin/bookings"})
public class AdminBookingServlet extends HttpServlet {
    private BookingDAO bookingDAO;
    @Override public void init() { bookingDAO = DAOFactory.getInstance().getBookingDAO(); }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        List<Booking> bookings = bookingDAO.findAll();
        String filterUser = req.getParameter("user");
        String filterMovie = req.getParameter("movie");
        String filterStatus = req.getParameter("status");

        // Stream API filtering
        if (filterUser != null && !filterUser.isEmpty()) {
            bookings = bookings.stream().filter(b -> b.getUserName() != null && b.getUserName().toLowerCase().contains(filterUser.toLowerCase())).collect(Collectors.toList());
        }
        if (filterMovie != null && !filterMovie.isEmpty()) {
            bookings = bookings.stream().filter(b -> b.getMovieTitle() != null && b.getMovieTitle().toLowerCase().contains(filterMovie.toLowerCase())).collect(Collectors.toList());
        }
        if (filterStatus != null && !filterStatus.isEmpty()) {
            bookings = bookings.stream().filter(b -> filterStatus.equals(b.getStatus())).collect(Collectors.toList());
        }

        req.setAttribute("bookings", bookings);
        req.getRequestDispatcher("/admin/bookings.jsp").forward(req, res);
    }
}

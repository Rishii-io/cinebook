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

@WebServlet(name = "AdminDashboardServlet", urlPatterns = {"/admin/dashboard"})
public class AdminDashboardServlet extends HttpServlet {
    private UserDAO userDAO; private MovieDAO movieDAO;
    private BookingDAO bookingDAO; private ReviewDAO reviewDAO;

    @Override public void init() {
        DAOFactory f = DAOFactory.getInstance();
        userDAO = f.getUserDAO(); movieDAO = f.getMovieDAO();
        bookingDAO = f.getBookingDAO(); reviewDAO = f.getReviewDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        // Stats
        req.setAttribute("totalUsers", userDAO.getTotalCount());
        req.setAttribute("totalMovies", movieDAO.getTotalCount());
        req.setAttribute("totalBookings", bookingDAO.getTotalCount());
        req.setAttribute("totalRevenue", bookingDAO.getTotalRevenue());

        // Recent bookings
        req.setAttribute("recentBookings", bookingDAO.findRecent(10));

        // Analytics using Stream API
        List<Booking> allBookings = bookingDAO.findAll();
        // Most booked movies
        Map<String, Long> movieBookingCount = allBookings.stream()
            .filter(b -> b.getMovieTitle() != null)
            .collect(Collectors.groupingBy(Booking::getMovieTitle, Collectors.counting()));
        List<Map.Entry<String, Long>> topMovies = movieBookingCount.entrySet().stream()
            .sorted(Map.Entry.<String, Long>comparingByValue().reversed())
            .limit(5).collect(Collectors.toList());

        // Revenue by movie
        Map<String, Double> revenueByMovie = allBookings.stream()
            .filter(b -> b.getMovieTitle() != null && ("CONFIRMED".equals(b.getStatus()) || "COMPLETED".equals(b.getStatus())))
            .collect(Collectors.groupingBy(Booking::getMovieTitle, Collectors.summingDouble(Booking::getTotalAmount)));
        List<Map.Entry<String, Double>> topRevenueMovies = revenueByMovie.entrySet().stream()
            .sorted(Map.Entry.<String, Double>comparingByValue().reversed())
            .limit(5).collect(Collectors.toList());

        // Top rated movies using Stream API
        List<Movie> topRated = movieDAO.findAll().stream()
            .sorted((a, b) -> Double.compare(b.getRating(), a.getRating()))
            .limit(5).collect(Collectors.toList());

        // Booking stats by status
        Map<String, Long> bookingsByStatus = allBookings.stream()
            .collect(Collectors.groupingBy(Booking::getStatus, Collectors.counting()));

        req.setAttribute("topMovies", topMovies);
        req.setAttribute("topRevenueMovies", topRevenueMovies);
        req.setAttribute("topRated", topRated);
        req.setAttribute("bookingsByStatus", bookingsByStatus);

        // Chart data as JSON strings
        StringBuilder labels = new StringBuilder("[");
        StringBuilder data = new StringBuilder("[");
        for (int i = 0; i < topMovies.size(); i++) {
            if (i > 0) { labels.append(","); data.append(","); }
            labels.append("\"").append(topMovies.get(i).getKey()).append("\"");
            data.append(topMovies.get(i).getValue());
        }
        labels.append("]"); data.append("]");
        req.setAttribute("chartLabels", labels.toString());
        req.setAttribute("chartData", data.toString());

        StringBuilder revLabels = new StringBuilder("[");
        StringBuilder revData = new StringBuilder("[");
        int idx = 0;
        for (Map.Entry<String, Double> e : topRevenueMovies) {
            if (idx > 0) { revLabels.append(","); revData.append(","); }
            revLabels.append("\"").append(e.getKey()).append("\"");
            revData.append(String.format("%.2f", e.getValue()));
            idx++;
        }
        revLabels.append("]"); revData.append("]");
        req.setAttribute("revChartLabels", revLabels.toString());
        req.setAttribute("revChartData", revData.toString());

        req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, res);
    }
}

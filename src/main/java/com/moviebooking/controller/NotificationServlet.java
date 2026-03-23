package com.moviebooking.controller;

import com.moviebooking.dao.NotificationDAO;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.Notification;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "NotificationServlet", urlPatterns = {"/user/notifications"})
public class NotificationServlet extends HttpServlet {
    private NotificationDAO notifDAO;
    @Override public void init() { notifDAO = DAOFactory.getInstance().getNotificationDAO(); }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int userId = (int) req.getSession().getAttribute("userId");
        List<Notification> notifications = notifDAO.findByUser(userId);
        req.setAttribute("notifications", notifications);
        req.getRequestDispatcher("/user/notifications.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int userId = (int) req.getSession().getAttribute("userId");
        String action = req.getParameter("action");
        if ("markRead".equals(action)) {
            int notifId = Integer.parseInt(req.getParameter("notifId"));
            notifDAO.markAsRead(notifId);
        } else if ("markAllRead".equals(action)) {
            notifDAO.markAllAsRead(userId);
        }
        res.sendRedirect(req.getContextPath() + "/user/notifications");
    }
}

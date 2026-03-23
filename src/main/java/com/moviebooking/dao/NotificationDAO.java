package com.moviebooking.dao;

import com.moviebooking.model.Notification;
import java.util.List;

public interface NotificationDAO {
    List<Notification> findByUser(int userId);
    int getUnreadCount(int userId);
    boolean insert(Notification notification);
    boolean markAsRead(int notificationId);
    boolean markAllAsRead(int userId);
}

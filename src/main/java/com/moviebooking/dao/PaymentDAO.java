package com.moviebooking.dao;

import com.moviebooking.model.*;
import java.util.List;

public interface PaymentDAO {
    Payment findByBooking(int bookingId);
    boolean insert(Payment payment);
    boolean updateStatus(int paymentId, String status);
}


package com.moviebooking.dao;

import com.moviebooking.model.Admin;

public interface AdminDAO {
    Admin findById(int adminId);
    Admin findByEmail(String email);
}

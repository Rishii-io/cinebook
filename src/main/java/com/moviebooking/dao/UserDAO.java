package com.moviebooking.dao;

import com.moviebooking.model.User;
import java.util.List;

public interface UserDAO {
    User findById(int userId);
    User findByEmail(String email);
    List<User> findAll();
    boolean insert(User user);
    boolean update(User user);
    boolean updatePassword(int userId, String passwordHash, String passwordSalt);
    boolean delete(int userId);
    boolean blockUser(int userId, boolean block);
    int getTotalCount();
}

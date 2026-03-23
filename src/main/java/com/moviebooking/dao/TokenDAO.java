package com.moviebooking.dao;

import com.moviebooking.model.Token;

public interface TokenDAO {
    boolean insert(Token token);
    Token findByValue(String tokenValue);
    boolean deactivate(String tokenValue);
    boolean deactivateAllForUser(int userId);
    boolean deleteExpired();
}

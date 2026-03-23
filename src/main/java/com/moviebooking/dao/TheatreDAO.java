package com.moviebooking.dao;

import com.moviebooking.model.Theatre;
import java.util.List;

public interface TheatreDAO {
    Theatre findById(int theatreId);
    List<Theatre> findAll();
}

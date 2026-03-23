package com.moviebooking.dao;

import com.moviebooking.model.Category;
import java.util.List;

public interface CategoryDAO {
    Category findById(int categoryId);
    List<Category> findAll();
}

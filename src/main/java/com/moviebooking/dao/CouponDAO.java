package com.moviebooking.dao;

import com.moviebooking.model.Coupon;
import java.util.List;

public interface CouponDAO {
    Coupon findById(int couponId);
    Coupon findByCode(String code);
    List<Coupon> findAll();
    List<Coupon> findActive();
    boolean insert(Coupon coupon);
    boolean update(Coupon coupon);
    boolean delete(int couponId);
    boolean incrementUsage(int couponId);
}

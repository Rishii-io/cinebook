package com.moviebooking.model;

import java.sql.Timestamp;

public class Coupon {
    private int couponId;
    private String code;
    private String description;
    private double discountPercent;
    private double discountAmount;
    private double minOrderAmount;
    private double maxDiscount;
    private int usageLimit;
    private int timesUsed;
    private Timestamp expiryDate;
    private boolean isActive;
    private Timestamp createdAt;

    public Coupon() {}

    public int getCouponId() { return couponId; }
    public void setCouponId(int couponId) { this.couponId = couponId; }
    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public double getDiscountPercent() { return discountPercent; }
    public void setDiscountPercent(double discountPercent) { this.discountPercent = discountPercent; }
    public double getDiscountAmount() { return discountAmount; }
    public void setDiscountAmount(double discountAmount) { this.discountAmount = discountAmount; }
    public double getMinOrderAmount() { return minOrderAmount; }
    public void setMinOrderAmount(double minOrderAmount) { this.minOrderAmount = minOrderAmount; }
    public double getMaxDiscount() { return maxDiscount; }
    public void setMaxDiscount(double maxDiscount) { this.maxDiscount = maxDiscount; }
    public int getUsageLimit() { return usageLimit; }
    public void setUsageLimit(int usageLimit) { this.usageLimit = usageLimit; }
    public int getTimesUsed() { return timesUsed; }
    public void setTimesUsed(int timesUsed) { this.timesUsed = timesUsed; }
    public Timestamp getExpiryDate() { return expiryDate; }
    public void setExpiryDate(Timestamp expiryDate) { this.expiryDate = expiryDate; }
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public boolean isValid() {
        return isActive && timesUsed < usageLimit && expiryDate.after(new Timestamp(System.currentTimeMillis()));
    }

    public double calculateDiscount(double orderAmount) {
        if (orderAmount < minOrderAmount) return 0;
        double disc;
        if (discountPercent > 0) {
            disc = orderAmount * discountPercent / 100;
        } else {
            disc = discountAmount;
        }
        return Math.min(disc, maxDiscount);
    }
}

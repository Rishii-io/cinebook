package com.moviebooking.dao;

import com.moviebooking.model.OTPVerification;

public interface OTPDAO {
    boolean insert(OTPVerification otp);
    OTPVerification findLatest(String email, String purpose);
    boolean markVerified(int otpId);
    boolean deleteExpired();
}

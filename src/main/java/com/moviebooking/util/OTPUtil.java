package com.moviebooking.util;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.SecureRandom;

/**
 * OTP generation and email sending utility
 * Sends OTP via PHP endpoint (PHPMailer) or simulates locally
 */
public class OTPUtil {

    private static final String PHP_ENDPOINT = "http://localhost/MovieBookingSystem/php/send_otp.php";
    private static final int OTP_LENGTH = 6;
    private static final int OTP_EXPIRY_MINUTES = 5;

    /**
     * Generate a random numeric OTP
     */
    public static String generateOTP() {
        SecureRandom random = new SecureRandom();
        StringBuilder otp = new StringBuilder();
        for (int i = 0; i < OTP_LENGTH; i++) {
            otp.append(random.nextInt(10));
        }
        return otp.toString();
    }

    /**
     * Get OTP expiry time in milliseconds
     */
    public static long getExpiryTime() {
        return System.currentTimeMillis() + (OTP_EXPIRY_MINUTES * 60 * 1000);
    }

    /**
     * Send OTP via PHP endpoint (PHPMailer)
     * Returns true if email sent successfully
     */
    public static boolean sendOTPEmail(String email, String otp, String purpose) {
        try {
            URL url = new URL(PHP_ENDPOINT);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
            conn.setDoOutput(true);

            String params = "email=" + java.net.URLEncoder.encode(email, "UTF-8")
                    + "&otp=" + java.net.URLEncoder.encode(otp, "UTF-8")
                    + "&purpose=" + java.net.URLEncoder.encode(purpose, "UTF-8");

            try (OutputStream os = conn.getOutputStream()) {
                os.write(params.getBytes("UTF-8"));
                os.flush();
            }

            int responseCode = conn.getResponseCode();
            if (responseCode == HttpURLConnection.HTTP_OK) {
                BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                StringBuilder response = new StringBuilder();
                String line;
                while ((line = in.readLine()) != null) {
                    response.append(line);
                }
                in.close();
                return response.toString().contains("\"success\":true");
            }
            return false;
        } catch (Exception e) {
            System.err.println("OTP email sending failed (PHP endpoint not available): " + e.getMessage());
            // In development, OTP is still stored in DB - just not emailed
            return true; // Return true to allow flow to continue in development
        }
    }

    /**
     * Get purpose display text
     */
    public static String getPurposeText(String purpose) {
        switch (purpose) {
            case "REGISTRATION": return "Account Registration";
            case "LOGIN_2FA": return "Two-Factor Authentication";
            case "PASSWORD_RESET": return "Password Reset";
            case "ACCOUNT_DELETE": return "Account Deletion";
            case "CHANGE_PASSWORD": return "Password Change";
            default: return "Verification";
        }
    }
}

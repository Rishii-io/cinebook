package com.moviebooking.util;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

/**
 * JWT-style token simulation using Base64 + HMAC-SHA256
 */
public class JWTUtil {
    private static final String SECRET_KEY = "MovieBookingSecretKey2026!@#$%^&*";
    private static final long TOKEN_VALIDITY = 24 * 60 * 60 * 1000; // 24 hours

    /**
     * Generate a JWT-style token
     */
    public static String generateToken(int id, String email, String role) {
        try {
            long expiry = System.currentTimeMillis() + TOKEN_VALIDITY;
            String header = Base64.getUrlEncoder().withoutPadding()
                    .encodeToString("{\"alg\":\"HS256\",\"typ\":\"JWT\"}".getBytes(StandardCharsets.UTF_8));
            String payload = Base64.getUrlEncoder().withoutPadding()
                    .encodeToString(String.format("{\"id\":%d,\"email\":\"%s\",\"role\":\"%s\",\"exp\":%d}",
                            id, email, role, expiry).getBytes(StandardCharsets.UTF_8));
            String signature = sign(header + "." + payload);
            return header + "." + payload + "." + signature;
        } catch (Exception e) {
            throw new RuntimeException("Error generating token", e);
        }
    }

    /**
     * Validate token and return payload or null if invalid
     */
    public static String validateToken(String token) {
        try {
            if (token == null || token.isEmpty()) return null;
            String[] parts = token.split("\\.");
            if (parts.length != 3) return null;

            String expectedSignature = sign(parts[0] + "." + parts[1]);
            if (!expectedSignature.equals(parts[2])) return null;

            String payload = new String(Base64.getUrlDecoder().decode(parts[1]), StandardCharsets.UTF_8);
            // Check expiry
            String expStr = payload.substring(payload.lastIndexOf("\"exp\":") + 6);
            expStr = expStr.substring(0, expStr.indexOf('}'));
            long expiry = Long.parseLong(expStr.trim());

            if (System.currentTimeMillis() > expiry) return null;
            return payload;
        } catch (Exception e) {
            return null;
        }
    }

    /**
     * Extract email from token payload
     */
    public static String getEmailFromToken(String token) {
        String payload = validateToken(token);
        if (payload == null) return null;
        try {
            int start = payload.indexOf("\"email\":\"") + 9;
            int end = payload.indexOf("\"", start);
            return payload.substring(start, end);
        } catch (Exception e) {
            return null;
        }
    }

    /**
     * Extract ID from token payload
     */
    public static int getIdFromToken(String token) {
        String payload = validateToken(token);
        if (payload == null) return -1;
        try {
            int start = payload.indexOf("\"id\":") + 5;
            int end = payload.indexOf(",", start);
            return Integer.parseInt(payload.substring(start, end).trim());
        } catch (Exception e) {
            return -1;
        }
    }

    /**
     * Extract role from token payload
     */
    public static String getRoleFromToken(String token) {
        String payload = validateToken(token);
        if (payload == null) return null;
        try {
            int start = payload.indexOf("\"role\":\"") + 8;
            int end = payload.indexOf("\"", start);
            return payload.substring(start, end);
        } catch (Exception e) {
            return null;
        }
    }

    private static String sign(String data) throws Exception {
        Mac mac = Mac.getInstance("HmacSHA256");
        SecretKeySpec secretKeySpec = new SecretKeySpec(
                SECRET_KEY.getBytes(StandardCharsets.UTF_8), "HmacSHA256");
        mac.init(secretKeySpec);
        byte[] hash = mac.doFinal(data.getBytes(StandardCharsets.UTF_8));
        return Base64.getUrlEncoder().withoutPadding().encodeToString(hash);
    }
}

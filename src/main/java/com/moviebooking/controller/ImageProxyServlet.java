package com.moviebooking.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;

@WebServlet(name = "ImageProxyServlet", urlPatterns = {"/image-proxy"})
public class ImageProxyServlet extends HttpServlet {

    private static final int MAX_SIZE = 5 * 1024 * 1024; // 5MB
    private static final int TIMEOUT = 8000; // 8 seconds

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String imageUrl = req.getParameter("url");

        if (imageUrl == null || imageUrl.trim().isEmpty()) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing url parameter");
            return;
        }

        // Only allow http/https URLs
        if (!imageUrl.startsWith("http://") && !imageUrl.startsWith("https://")) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid URL scheme");
            return;
        }

        HttpURLConnection conn = null;
        try {
            URL url = new URL(imageUrl);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(TIMEOUT);
            conn.setReadTimeout(TIMEOUT);
            conn.setInstanceFollowRedirects(true);
            // Mimic a browser request
            conn.setRequestProperty("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36");
            conn.setRequestProperty("Accept", "image/webp,image/apng,image/*,*/*;q=0.8");
            conn.setRequestProperty("Referer", url.getProtocol() + "://" + url.getHost() + "/");

            int responseCode = conn.getResponseCode();
            if (responseCode != HttpURLConnection.HTTP_OK) {
                res.sendError(HttpServletResponse.SC_BAD_GATEWAY, "Remote server returned " + responseCode);
                return;
            }

            String contentType = conn.getContentType();
            if (contentType == null || !contentType.startsWith("image/")) {
                contentType = "image/jpeg"; // default fallback
            }

            int contentLength = conn.getContentLength();
            if (contentLength > MAX_SIZE) {
                res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Image too large");
                return;
            }

            res.setContentType(contentType);
            // Cache for 24 hours
            res.setHeader("Cache-Control", "public, max-age=86400");
            res.setHeader("Access-Control-Allow-Origin", "*");

            try (InputStream in = conn.getInputStream();
                 OutputStream out = res.getOutputStream()) {
                byte[] buffer = new byte[8192];
                int bytesRead;
                int totalRead = 0;
                while ((bytesRead = in.read(buffer)) != -1) {
                    totalRead += bytesRead;
                    if (totalRead > MAX_SIZE) {
                        break; // stop if too large
                    }
                    out.write(buffer, 0, bytesRead);
                }
                out.flush();
            }
        } catch (Exception e) {
            if (!res.isCommitted()) {
                res.sendError(HttpServletResponse.SC_BAD_GATEWAY, "Failed to fetch image");
            }
        } finally {
            if (conn != null) {
                conn.disconnect();
            }
        }
    }
}

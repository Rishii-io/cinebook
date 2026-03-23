package com.moviebooking.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import java.io.IOException;

@WebFilter(filterName = "LoggingFilter", urlPatterns = {"/*"})
public class LoggingFilter implements Filter {
    @Override public void init(FilterConfig fc) {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        long start = System.currentTimeMillis();
        String method = req.getMethod();
        String uri = req.getRequestURI();

        chain.doFilter(request, response);

        long duration = System.currentTimeMillis() - start;
        System.out.printf("[%s] %s %s - %dms%n", 
            java.time.LocalDateTime.now().toString(), method, uri, duration);
    }

    @Override public void destroy() {}
}

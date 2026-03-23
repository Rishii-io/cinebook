package com.moviebooking.filter;

import com.moviebooking.util.JWTUtil;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter(filterName = "AdminAuthFilter", urlPatterns = {"/admin/*"})
public class AdminAuthFilter implements Filter {
    @Override public void init(FilterConfig fc) {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        String uri = req.getRequestURI();

        // Allow admin login page
        if (uri.endsWith("/admin/login") || uri.endsWith("/admin/login.jsp")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        boolean authenticated = false;

        if (session != null && session.getAttribute("adminId") != null) {
            authenticated = true;
        }

        if (!authenticated) {
            Cookie[] cookies = req.getCookies();
            if (cookies != null) {
                for (Cookie cookie : cookies) {
                    if ("adminToken".equals(cookie.getName())) {
                        String role = JWTUtil.getRoleFromToken(cookie.getValue());
                        if (role != null && (role.equals("ADMIN") || role.equals("SUPER_ADMIN"))) {
                            session = req.getSession(true);
                            session.setAttribute("adminId", JWTUtil.getIdFromToken(cookie.getValue()));
                            session.setAttribute("adminEmail", JWTUtil.getEmailFromToken(cookie.getValue()));
                            session.setAttribute("adminRole", role);
                            authenticated = true;
                        }
                        break;
                    }
                }
            }
        }

        if (authenticated) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(req.getContextPath() + "/admin/login");
        }
    }

    @Override public void destroy() {}
}

package com.moviebooking.filter;

import com.moviebooking.dao.UserDAO;
import com.moviebooking.factory.DAOFactory;
import com.moviebooking.model.User;
import com.moviebooking.util.JWTUtil;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter(filterName = "AuthFilter", urlPatterns = {"/user/*"})
public class AuthFilter implements Filter {
    private UserDAO userDAO;

    @Override
    public void init(FilterConfig fc) {
        userDAO = DAOFactory.getInstance().getUserDAO();
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        boolean authenticated = false;

        // Check session
        if (session != null && session.getAttribute("userId") != null) {
            authenticated = true;
        }

        // Check JWT token in cookie
        if (!authenticated) {
            Cookie[] cookies = req.getCookies();
            if (cookies != null) {
                for (Cookie cookie : cookies) {
                    if ("authToken".equals(cookie.getName())) {
                        String payload = JWTUtil.validateToken(cookie.getValue());
                        if (payload != null) {
                            int userId = JWTUtil.getIdFromToken(cookie.getValue());
                            String email = JWTUtil.getEmailFromToken(cookie.getValue());
                            if (userId > 0) {
                                session = req.getSession(true);
                                session.setAttribute("userId", userId);
                                session.setAttribute("userEmail", email);
                                // Restore userName from DB so navbar shows correct name
                                try {
                                    User user = userDAO.findById(userId);
                                    if (user != null) {
                                        session.setAttribute("userName", user.getFullName());
                                    }
                                } catch (Exception ignored) {}
                                authenticated = true;
                            }
                        }
                        break;
                    }
                }
            }
        }

        if (authenticated) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(req.getContextPath() + "/login");
        }
    }

    @Override
    public void destroy() {}
}

package com.moviebooking.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "PageServlet", urlPatterns = {"/about", "/contact", "/terms"})
public class PageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/about":
                req.getRequestDispatcher("/user/about.jsp").forward(req, res);
                break;
            case "/contact":
                req.getRequestDispatcher("/user/contact.jsp").forward(req, res);
                break;
            case "/terms":
                req.getRequestDispatcher("/user/terms.jsp").forward(req, res);
                break;
            default:
                res.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
}

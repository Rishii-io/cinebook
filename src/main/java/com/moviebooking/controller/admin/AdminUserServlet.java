package com.moviebooking.controller.admin;

import com.moviebooking.dao.*;
import com.moviebooking.factory.DAOFactory;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "AdminUserServlet", urlPatterns = {"/admin/users", "/admin/user-block", "/admin/user-delete"})
public class AdminUserServlet extends HttpServlet {
    private UserDAO userDAO;
    @Override public void init() { userDAO = DAOFactory.getInstance().getUserDAO(); }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        switch (req.getServletPath()) {
            case "/admin/users":
                req.setAttribute("users", userDAO.findAll());
                req.getRequestDispatcher("/admin/users.jsp").forward(req, res); break;
            case "/admin/user-block":
                int uid = Integer.parseInt(req.getParameter("id"));
                boolean block = "true".equals(req.getParameter("block"));
                userDAO.blockUser(uid, block);
                res.sendRedirect(req.getContextPath() + "/admin/users?msg=" + (block ? "blocked" : "unblocked")); break;
            case "/admin/user-delete":
                userDAO.delete(Integer.parseInt(req.getParameter("id")));
                res.sendRedirect(req.getContextPath() + "/admin/users?msg=deleted"); break;
        }
    }
}

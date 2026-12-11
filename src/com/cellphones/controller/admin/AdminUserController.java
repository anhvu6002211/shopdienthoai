package com.cellphones.controller.admin;

import com.cellphones.dao.UserDAO;
import com.cellphones.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "AdminUserController", urlPatterns = "/admin/users")
public class AdminUserController extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("form".equalsIgnoreCase(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                try {
                    request.setAttribute("user", userDAO.getUserById(Integer.parseInt(idStr)));
                } catch (NumberFormatException ignored) {}
            }
            request.getRequestDispatcher("/WEB-INF/views/admin/user-form.jsp").forward(request, response);
        } else {
            request.setAttribute("users", userDAO.getAllUsers());
            request.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("save".equalsIgnoreCase(action)) {
            User u = new User();
            String idStr = request.getParameter("id");
            u.setUsername(request.getParameter("username"));
            u.setPassword(request.getParameter("password"));
            u.setFullName(request.getParameter("fullName"));
            u.setEmail(request.getParameter("email"));
            u.setPhone(request.getParameter("phone"));
            u.setAddress(request.getParameter("address"));
            u.setRole(request.getParameter("role"));
            u.setStatus(request.getParameter("status"));

            if (idStr != null && !idStr.isEmpty()) {
                u.setId(Integer.parseInt(idStr));
                userDAO.updateUser(u);
            } else {
                userDAO.insertUser(u);
            }
        } else if ("toggleStatus".equalsIgnoreCase(action)) {
            try {
                userDAO.toggleStatus(Integer.parseInt(request.getParameter("id")));
            } catch (Exception ignored) {}
        }
        response.sendRedirect(request.getContextPath() + "/admin/users");
    }
}

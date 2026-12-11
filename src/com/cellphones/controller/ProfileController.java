package com.cellphones.controller;

import com.cellphones.dao.UserDAO;
import com.cellphones.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "ProfileController", urlPatterns = "/profile")
public class ProfileController extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User currentUser = session != null ? (User) session.getAttribute("currentUser") : null;
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=" + request.getContextPath() + "/profile");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/client/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User currentUser = session != null ? (User) session.getAttribute("currentUser") : null;
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (newPassword != null && !newPassword.isEmpty()) {
            if (newPassword.length() < 6) {
                request.setAttribute("errorMessage", "Mật khẩu mới phải có ít nhất 6 ký tự!");
                request.getRequestDispatcher("/WEB-INF/views/client/profile.jsp").forward(request, response);
                return;
            }
            if (!newPassword.equals(confirmPassword)) {
                request.setAttribute("errorMessage", "Mật khẩu xác nhận không khớp!");
                request.getRequestDispatcher("/WEB-INF/views/client/profile.jsp").forward(request, response);
                return;
            }
        }

        User updated = new User();
        updated.setId(currentUser.getId());
        updated.setFullName(fullName != null ? fullName.trim() : currentUser.getFullName());
        updated.setEmail(email != null ? email.trim() : currentUser.getEmail());
        updated.setPhone(phone != null ? phone.trim() : "");
        updated.setAddress(address != null ? address.trim() : "");
        updated.setPassword(newPassword);

        if (userDAO.updateProfile(updated)) {
            User refreshed = userDAO.getUserById(currentUser.getId());
            if (refreshed != null) {
                session.setAttribute("currentUser", refreshed);
            }
            request.setAttribute("successMessage", "Cập nhật thông tin tài khoản thành công!");
        } else {
            request.setAttribute("errorMessage", "Không thể cập nhật thông tin. Vui lòng thử lại!");
        }

        request.getRequestDispatcher("/WEB-INF/views/client/profile.jsp").forward(request, response);
    }
}

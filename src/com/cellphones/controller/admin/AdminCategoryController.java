package com.cellphones.controller.admin;

import com.cellphones.dao.CategoryDAO;
import com.cellphones.model.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "AdminCategoryController", urlPatterns = "/admin/categories")
public class AdminCategoryController extends HttpServlet {

    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("form".equalsIgnoreCase(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                try {
                    request.setAttribute("category", categoryDAO.getCategoryById(Integer.parseInt(idStr)));
                } catch (NumberFormatException ignored) {}
            }
            request.getRequestDispatcher("/WEB-INF/views/admin/category-form.jsp").forward(request, response);
        } else {
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/WEB-INF/views/admin/categories.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("save".equalsIgnoreCase(action)) {
            Category c = new Category();
            String idStr = request.getParameter("id");
            c.setName(request.getParameter("name"));
            c.setSlug(request.getParameter("slug"));
            c.setIcon(request.getParameter("icon"));
            c.setImage(request.getParameter("image"));
            c.setDescription(request.getParameter("description"));
            int displayOrder = 0;
            try { displayOrder = Integer.parseInt(request.getParameter("displayOrder")); } catch (Exception ignored) {}
            c.setDisplayOrder(displayOrder);
            int status = 1;
            try { status = Integer.parseInt(request.getParameter("status")); } catch (Exception ignored) {}
            c.setStatus(status);

            if (idStr != null && !idStr.isEmpty()) {
                c.setId(Integer.parseInt(idStr));
                categoryDAO.updateCategory(c);
            } else {
                categoryDAO.insertCategory(c);
            }
        } else if ("delete".equalsIgnoreCase(action)) {
            try {
                categoryDAO.deleteCategory(Integer.parseInt(request.getParameter("id")));
            } catch (Exception ignored) {}
        }
        response.sendRedirect(request.getContextPath() + "/admin/categories");
    }
}

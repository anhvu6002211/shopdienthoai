package com.cellphones.controller;

import com.cellphones.dao.CategoryDAO;
import com.cellphones.dao.ProductDAO;
import com.cellphones.model.Category;
import com.cellphones.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet(name = "CategoryController", urlPatterns = "/category")
public class CategoryController extends HttpServlet {

    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final ProductDAO productDAO = new ProductDAO();
    private static final int PAGE_SIZE = 12;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer categoryId = null;
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                categoryId = Integer.parseInt(idStr.trim());
            } catch (NumberFormatException ignored) {}
        }

        String brand = request.getParameter("brand");
        if (brand != null && brand.trim().isEmpty()) brand = null;

        String priceRange = request.getParameter("price");
        BigDecimal minPrice = null;
        BigDecimal maxPrice = null;
        if ("under_5m".equals(priceRange)) {
            maxPrice = new BigDecimal("5000000");
        } else if ("5m_10m".equals(priceRange)) {
            minPrice = new BigDecimal("5000000");
            maxPrice = new BigDecimal("10000000");
        } else if ("10m_20m".equals(priceRange)) {
            minPrice = new BigDecimal("10000000");
            maxPrice = new BigDecimal("20000000");
        } else if ("above_20m".equals(priceRange)) {
            minPrice = new BigDecimal("20000000");
        }

        String sort = request.getParameter("sort");
        int page = 1;
        try {
            if (request.getParameter("page") != null) {
                page = Math.max(1, Integer.parseInt(request.getParameter("page")));
            }
        } catch (NumberFormatException ignored) {}

        Category currentCategory = (categoryId != null && categoryId > 0)
                ? categoryDAO.getCategoryById(categoryId) : null;

        int totalProducts = productDAO.countFilterProducts(null, categoryId, brand, minPrice, maxPrice);
        int totalPages = (int) Math.ceil((double) totalProducts / PAGE_SIZE);
        List<Product> products = productDAO.filterProducts(null, categoryId, brand, minPrice, maxPrice, sort, page, PAGE_SIZE);

        request.setAttribute("categories", categoryDAO.getActiveCategories());
        request.setAttribute("currentCategory", currentCategory);
        request.setAttribute("brands", productDAO.getAllBrands());
        request.setAttribute("products", products);
        request.setAttribute("totalProducts", totalProducts);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("currentPage", page);
        request.setAttribute("selectedBrand", brand);
        request.setAttribute("selectedPrice", priceRange);
        request.setAttribute("selectedSort", sort);

        request.getRequestDispatcher("/WEB-INF/views/client/category.jsp").forward(request, response);
    }
}

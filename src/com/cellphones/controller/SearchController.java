package com.cellphones.controller;

import com.cellphones.dao.CategoryDAO;
import com.cellphones.dao.ProductDAO;
import com.cellphones.model.Product;
import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet(name = "SearchController", urlPatterns = "/search")
public class SearchController extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final Gson gson = new Gson();
    private static final int PAGE_SIZE = 12;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        String ajax = request.getParameter("ajax");

        if ("1".equals(ajax)) {
            response.setContentType("application/json; charset=UTF-8");
            List<Product> suggestions = productDAO.filterProducts(keyword, null, null, null, null, "popular", 1, 6);
            response.getWriter().write(gson.toJson(suggestions));
            return;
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

        int totalProducts = productDAO.countFilterProducts(keyword, null, brand, minPrice, maxPrice);
        int totalPages = (int) Math.ceil((double) totalProducts / PAGE_SIZE);
        List<Product> products = productDAO.filterProducts(keyword, null, brand, minPrice, maxPrice, sort, page, PAGE_SIZE);

        request.setAttribute("categories", categoryDAO.getActiveCategories());
        request.setAttribute("brands", productDAO.getAllBrands());
        request.setAttribute("products", products);
        request.setAttribute("keyword", keyword);
        request.setAttribute("totalProducts", totalProducts);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("currentPage", page);
        request.setAttribute("selectedBrand", brand);
        request.setAttribute("selectedPrice", priceRange);
        request.setAttribute("selectedSort", sort);

        request.getRequestDispatcher("/WEB-INF/views/client/search.jsp").forward(request, response);
    }
}

package com.cellphones.controller;

import com.cellphones.dao.CategoryDAO;
import com.cellphones.dao.ProductDAO;
import com.cellphones.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * ProductDetailController - Hiển thị chi tiết sản phẩm.
 * Trường model_3d được truyền tự động qua đối tượng Product tới JSP.
 */
@WebServlet(name = "ProductDetailController", urlPatterns = "/product")
public class ProductDetailController extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String slug = request.getParameter("slug");
        Product product = null;

        // Tìm sản phẩm theo ID hoặc slug
        if (idStr != null && !idStr.isEmpty()) {
            try {
                product = productDAO.getProductById(Integer.parseInt(idStr));
            } catch (NumberFormatException ignored) {}
        }
        if (product == null && slug != null && !slug.isEmpty()) {
            product = productDAO.getProductBySlug(slug);
        }

        // Nếu không tìm thấy sản phẩm, redirect về trang chủ
        if (product == null) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        // Phân tích thông số kỹ thuật (format: "Key: Value|Key2: Value2")
        List<String[]> specsList = new ArrayList<>();
        if (product.getSpecs() != null && !product.getSpecs().isEmpty()) {
            String[] specPairs = product.getSpecs().split("\\|");
            for (String pair : specPairs) {
                String[] parts = pair.split(":", 2);
                if (parts.length == 2) {
                    specsList.add(new String[]{parts[0].trim(), parts[1].trim()});
                } else {
                    specsList.add(new String[]{"Thông tin", pair.trim()});
                }
            }
        }

        // Lấy danh mục và sản phẩm liên quan
        var category = categoryDAO.getCategoryById(product.getCategoryId());
        var relatedProducts = productDAO.getRelatedProducts(product.getCategoryId(), product.getId(), 4);
        var categories = categoryDAO.getActiveCategories();

        // Đặt attributes cho JSP (product.model3d được truy cập trực tiếp qua ${product.model3d})
        request.setAttribute("product", product);
        request.setAttribute("specsList", specsList);
        request.setAttribute("category", category);
        request.setAttribute("relatedProducts", relatedProducts);
        request.setAttribute("categories", categories);

        request.getRequestDispatcher("/WEB-INF/views/client/product-detail.jsp").forward(request, response);
    }
}

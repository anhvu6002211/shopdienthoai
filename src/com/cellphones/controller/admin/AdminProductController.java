package com.cellphones.controller.admin;

import com.cellphones.dao.CategoryDAO;
import com.cellphones.dao.ProductDAO;
import com.cellphones.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;

/**
 * AdminProductController - Quản lý sản phẩm phía Admin.
 * GIAI ĐOẠN 2: Bổ sung xử lý trường model_3d (Sketchfab 3D Model).
 */
@WebServlet(name = "AdminProductController", urlPatterns = "/admin/products")
public class AdminProductController extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("form".equalsIgnoreCase(action)) {
            // Hiển thị form thêm/sửa sản phẩm
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                try {
                    Product product = productDAO.getProductById(Integer.parseInt(idStr));
                    request.setAttribute("product", product);
                } catch (NumberFormatException ignored) {}
            }
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/WEB-INF/views/admin/product-form.jsp").forward(request, response);
        } else {
            // Danh sách sản phẩm
            request.setAttribute("products", productDAO.getAllProducts());
            request.getRequestDispatcher("/WEB-INF/views/admin/products.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("save".equalsIgnoreCase(action)) {
            try {
                String idStr = request.getParameter("id");
                int categoryId = Integer.parseInt(request.getParameter("categoryId"));
                String name = request.getParameter("name");
                String slug = request.getParameter("slug");
                String brand = request.getParameter("brand");
                BigDecimal price = new BigDecimal(request.getParameter("price"));
                BigDecimal salePrice = new BigDecimal(request.getParameter("salePrice"));
                int stock = Integer.parseInt(request.getParameter("stock"));
                String image = request.getParameter("image");
                String shortDesc = request.getParameter("shortDesc");
                String description = request.getParameter("description");
                String specs = request.getParameter("specs");
                int isFeatured = "1".equals(request.getParameter("isFeatured")) ? 1 : 0;
                int isHotSale = "1".equals(request.getParameter("isHotSale")) ? 1 : 0;
                int status = "1".equals(request.getParameter("status")) ? 1 : 0;

                // ===== GIAI ĐOẠN 2: Đọc trường model_3d =====
                String model3d = request.getParameter("model3d");

                // Auto-generate slug nếu trống
                if (slug == null || slug.trim().isEmpty()) {
                    slug = name.trim().toLowerCase()
                              .replaceAll("[^a-z0-9]", "-")
                              .replaceAll("-+", "-");
                }

                Product p = new Product();
                p.setCategoryId(categoryId);
                p.setName(name);
                p.setSlug(slug);
                p.setBrand(brand);
                p.setPrice(price);
                p.setSalePrice(salePrice);
                p.setStock(stock);
                p.setImage(image);
                p.setShortDesc(shortDesc);
                p.setDescription(description);
                p.setSpecs(specs);
                p.setIsFeatured(isFeatured);
                p.setIsHotSale(isHotSale);
                p.setStatus(status);
                p.setModel3d(model3d); // GIAI ĐOẠN 2

                if (idStr != null && !idStr.isEmpty()) {
                    // Cập nhật sản phẩm
                    p.setId(Integer.parseInt(idStr));
                    productDAO.updateProduct(p);
                    request.getSession().setAttribute("adminSuccess", "Đã cập nhật thông tin sản phẩm thành công!");
                } else {
                    // Thêm mới sản phẩm
                    if (productDAO.insertProduct(p)) {
                        request.getSession().setAttribute("adminSuccess", "Đã thêm sản phẩm mới thành công!");
                    } else {
                        request.getSession().setAttribute("adminError", "Không thể thêm sản phẩm! Vui lòng kiểm tra lại slug hoặc thông tin nhập.");
                    }
                }
            } catch (Exception e) {
                request.getSession().setAttribute("adminError", "Lỗi cập nhật: " + e.getMessage());
            }
        } else if ("delete".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                productDAO.deleteProduct(id);
                request.getSession().setAttribute("adminSuccess", "Đã xóa sản phẩm thành công!");
            } catch (Exception e) {
                request.getSession().setAttribute("adminError", "Lỗi xóa sản phẩm: " + e.getMessage());
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/products");
    }
}

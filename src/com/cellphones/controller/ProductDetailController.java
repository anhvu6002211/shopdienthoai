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
            } catch (NumberFormatException ignored) {
            }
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
                    specsList.add(new String[] { parts[0].trim(), parts[1].trim() });
                } else {
                    specsList.add(new String[] { "Thông tin", pair.trim() });
                }
            }
        }

        // Lấy danh mục và sản phẩm liên quan
        var category = categoryDAO.getCategoryById(product.getCategoryId());
        var relatedProducts = productDAO.getRelatedProducts(product.getCategoryId(), product.getId(), 4);
        var categories = categoryDAO.getActiveCategories();

        // Tùy biến phiên bản màu sắc & dung lượng theo từng loại sản phẩm (kèm chênh
        // lệch giá)
        int catId = product.getCategoryId();
        String lowerName = product.getName() != null ? product.getName().toLowerCase() : "";
        List<String> colorOptions = new ArrayList<>();
        String storageLabel = "Dung lượng bộ nhớ:";
        // Mỗi phần tử: { "Tên phiên bản", "Chênh lệch giá (VND)", "active/"" }
        List<String[]> storageOptions = new ArrayList<>();

        if (catId == 1) { // Điện thoại
            if (lowerName.contains("iphone")) {
                colorOptions.add("Titan Tự Nhiên");
                colorOptions.add("Titan Sa Mạc");
                colorOptions.add("Titan Đen");
                colorOptions.add("Titan Trắng");
            } else {
                colorOptions.add("Đen Obsidian");
                colorOptions.add("Xám Titan");
                colorOptions.add("Xanh Dương");
            }

            long baseOffset = 0;
            String defaultCap = "128";
            if (lowerName.contains("1tb") || lowerName.contains("1 tb")) {
                baseOffset = -11000000L;
                defaultCap = "1TB";
            } else if (lowerName.contains("512gb") || lowerName.contains("512 gb")) {
                baseOffset = -6000000L;
                defaultCap = "512";
            } else if (lowerName.contains("256gb") || lowerName.contains("256 gb")) {
                baseOffset = -3000000L;
                defaultCap = "256";
            }

            if (lowerName.contains("iphone")) {
                storageOptions.add(new String[] { "128 GB", String.valueOf(baseOffset),
                        "128".equals(defaultCap) ? "active" : "" });
            }
            storageOptions.add(new String[] { "256 GB", String.valueOf(baseOffset + 3000000L),
                    "256".equals(defaultCap) || ("128".equals(defaultCap) && !lowerName.contains("iphone")) ? "active"
                            : "" });
            storageOptions.add(new String[] { "512 GB", String.valueOf(baseOffset + 6000000L),
                    "512".equals(defaultCap) ? "active" : "" });
            if (lowerName.contains("iphone") || lowerName.contains("ultra") || lowerName.contains("pro")) {
                storageOptions.add(new String[] { "1 TB", String.valueOf(baseOffset + 11000000L),
                        "1TB".equals(defaultCap) ? "active" : "" });
            }
            // Đảm bảo luôn có đúng 1 option active với delta = 0 nếu chưa match
            boolean hasActive = storageOptions.stream().anyMatch(o -> "active".equals(o[2]));
            if (!hasActive && !storageOptions.isEmpty()) {
                storageOptions.get(0)[2] = "active";
                long shift = Long.parseLong(storageOptions.get(0)[1]);
                for (String[] o : storageOptions) {
                    o[1] = String.valueOf(Long.parseLong(o[1]) - shift);
                }
            }
        } else if (catId == 2) { // Laptop
            colorOptions.add("Xám Không Gian");
            colorOptions.add("Bạc Ánh Kim");
            colorOptions.add("Đen Carbon");
            storageLabel = "Cấu hình RAM / SSD:";
            storageOptions.add(new String[] { "16GB / 512GB SSD", "0", "active" });
            storageOptions.add(new String[] { "16GB / 1TB SSD", "2500000", "" });
            storageOptions.add(new String[] { "32GB / 1TB SSD", "5500000", "" });
        } else if (catId == 3) { // Máy tính bảng
            colorOptions.add("Xám Không Gian");
            colorOptions.add("Bạc");
            colorOptions.add("Xanh Dương");
            storageOptions.add(new String[] { "128 GB Wi-Fi", "0", "active" });
            storageOptions.add(new String[] { "256 GB Wi-Fi", "2500000", "" });
            storageOptions.add(new String[] { "256 GB 5G", "5000000", "" });
        } else if (catId == 4) { // Âm thanh & Tai nghe
            if (lowerName.contains("airpods")) {
                colorOptions.add("Trắng (USB-C)");
                storageLabel = "Phiên bản:";
                storageOptions.add(new String[] { "Chính hãng VN/A", "0", "active" });
            } else {
                colorOptions.add("Đen Nhám");
                colorOptions.add("Trắng Bạc");
                colorOptions.add("Xanh Navy");
                storageLabel = null;
            }
        } else if (catId == 5) { // Đồng hồ thông minh
            colorOptions.add("Đen Midnight");
            colorOptions.add("Bạc Starlight");
            colorOptions.add("Cam Titanium");
            storageLabel = "Kích thước mặt:";
            storageOptions.add(new String[] { "41mm - GPS", "0", "active" });
            storageOptions.add(new String[] { "45mm - GPS", "1000000", "" });
            storageOptions.add(new String[] { "49mm - LTE", "3500000", "" });
        } else { // Phụ kiện
            colorOptions.add("Đen");
            colorOptions.add("Trắng");
            colorOptions.add("Xám");
            storageLabel = null;
        }

        // Đặt attributes cho JSP (product.model3d được truy cập trực tiếp qua
        // ${product.model3d})
        request.setAttribute("product", product);
        request.setAttribute("specsList", specsList);
        request.setAttribute("category", category);
        request.setAttribute("relatedProducts", relatedProducts);
        request.setAttribute("categories", categories);
        request.setAttribute("colorOptions", colorOptions);
        request.setAttribute("storageLabel", storageLabel);
        request.setAttribute("storageOptions", storageOptions);

        request.getRequestDispatcher("/WEB-INF/views/client/product-detail.jsp").forward(request, response);
    }
}

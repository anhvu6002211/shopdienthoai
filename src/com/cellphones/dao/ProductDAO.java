package com.cellphones.dao;

import com.cellphones.config.DBContext;
import com.cellphones.model.Product;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * ProductDAO - Data Access Object cho bảng products.
 * GIAI ĐOẠN 2: Bổ sung trường model_3d (Sketchfab 3D Model ID).
 */
public class ProductDAO {

    /**
     * Ánh xạ một dòng ResultSet thành đối tượng Product.
     * Bổ sung đọc cột model_3d từ database.
     */
    private Product mapResultSetToProduct(ResultSet rs) throws SQLException {
        Product p = new Product(
            rs.getInt("id"),
            rs.getInt("category_id"),
            rs.getString("name"),
            rs.getString("slug"),
            rs.getString("brand"),
            rs.getBigDecimal("price"),
            rs.getBigDecimal("sale_price"),
            rs.getInt("stock"),
            rs.getString("image"),
            rs.getString("short_desc"),
            rs.getString("description"),
            rs.getString("specs"),
            rs.getInt("is_featured"),
            rs.getInt("is_hot_sale"),
            rs.getInt("sold_quantity"),
            rs.getInt("view_count"),
            rs.getInt("status"),
            rs.getTimestamp("created_at")
        );

        // Đọc category_name nếu có trong ResultSet (từ JOIN)
        try {
            p.setCategoryName(rs.getString("category_name"));
        } catch (SQLException ignored) {}

        // ===== GIAI ĐOẠN 2: Đọc model_3d =====
        try {
            p.setModel3d(rs.getString("model_3d"));
        } catch (SQLException ignored) {}

        return p;
    }

    // ========================= SELECT QUERIES =========================

    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p JOIN categories c ON p.category_id = c.id ORDER BY p.id DESC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapResultSetToProduct(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Product getProductById(int id) {
        String sql = "SELECT p.*, c.name AS category_name FROM products p JOIN categories c ON p.category_id = c.id WHERE p.id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToProduct(rs);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public Product getProductBySlug(String slug) {
        String sql = "SELECT p.*, c.name AS category_name FROM products p JOIN categories c ON p.category_id = c.id WHERE p.slug = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, slug);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToProduct(rs);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public List<Product> getFeaturedProducts(int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p JOIN categories c ON p.category_id = c.id WHERE p.status = 1 AND p.is_featured = 1 ORDER BY p.sold_quantity DESC, p.id DESC LIMIT ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToProduct(rs));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Product> getHotSaleProducts(int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p JOIN categories c ON p.category_id = c.id WHERE p.status = 1 AND p.is_hot_sale = 1 ORDER BY p.sold_quantity DESC LIMIT ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToProduct(rs));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Product> getProductsByCategory(int categoryId, int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p JOIN categories c ON p.category_id = c.id WHERE p.status = 1 AND p.category_id = ? ORDER BY p.id DESC LIMIT ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            ps.setInt(2, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToProduct(rs));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Product> getRelatedProducts(int categoryId, int excludeId, int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p JOIN categories c ON p.category_id = c.id WHERE p.status = 1 AND p.category_id = ? AND p.id != ? ORDER BY RAND() LIMIT ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            ps.setInt(2, excludeId);
            ps.setInt(3, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToProduct(rs));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /**
     * Lọc và tìm kiếm sản phẩm nâng cao.
     */
    public List<Product> filterProducts(String keyword, Integer categoryId, String brand,
                                         BigDecimal minPrice, BigDecimal maxPrice,
                                         String sortBy, int page, int pageSize) {
        List<Product> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT p.*, c.name AS category_name FROM products p JOIN categories c ON p.category_id = c.id WHERE p.status = 1"
        );
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (p.name LIKE ? OR p.brand LIKE ? OR p.short_desc LIKE ?)");
            String like = "%" + keyword.trim() + "%";
            params.add(like);
            params.add(like);
            params.add(like);
        }
        if (categoryId != null && categoryId.intValue() > 0) {
            sql.append(" AND p.category_id = ?");
            params.add(categoryId);
        }
        if (brand != null && !brand.trim().isEmpty() && !"all".equalsIgnoreCase(brand)) {
            sql.append(" AND p.brand = ?");
            params.add(brand);
        }
        if (minPrice != null && minPrice.compareTo(BigDecimal.ZERO) > 0) {
            sql.append(" AND p.sale_price >= ?");
            params.add(minPrice);
        }
        if (maxPrice != null && maxPrice.compareTo(BigDecimal.ZERO) > 0) {
            sql.append(" AND p.sale_price <= ?");
            params.add(maxPrice);
        }

        // Sắp xếp
        if ("price_asc".equalsIgnoreCase(sortBy)) {
            sql.append(" ORDER BY p.sale_price ASC");
        } else if ("price_desc".equalsIgnoreCase(sortBy)) {
            sql.append(" ORDER BY p.sale_price DESC");
        } else if ("popular".equalsIgnoreCase(sortBy)) {
            sql.append(" ORDER BY p.sold_quantity DESC");
        } else {
            sql.append(" ORDER BY p.id DESC");
        }

        sql.append(" LIMIT ? OFFSET ?");
        params.add(pageSize);
        params.add((page - 1) * pageSize);

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToProduct(rs));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /**
     * Đếm số sản phẩm theo bộ lọc.
     */
    public int countFilterProducts(String keyword, Integer categoryId, String brand,
                                    BigDecimal minPrice, BigDecimal maxPrice) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM products p WHERE p.status = 1");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (p.name LIKE ? OR p.brand LIKE ? OR p.short_desc LIKE ?)");
            String like = "%" + keyword.trim() + "%";
            params.add(like);
            params.add(like);
            params.add(like);
        }
        if (categoryId != null && categoryId.intValue() > 0) {
            sql.append(" AND p.category_id = ?");
            params.add(categoryId);
        }
        if (brand != null && !brand.trim().isEmpty() && !"all".equalsIgnoreCase(brand)) {
            sql.append(" AND p.brand = ?");
            params.add(brand);
        }
        if (minPrice != null && minPrice.compareTo(BigDecimal.ZERO) > 0) {
            sql.append(" AND p.sale_price >= ?");
            params.add(minPrice);
        }
        if (maxPrice != null && maxPrice.compareTo(BigDecimal.ZERO) > 0) {
            sql.append(" AND p.sale_price <= ?");
            params.add(maxPrice);
        }

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /**
     * Lấy danh sách thương hiệu (brand) duy nhất.
     */
    public List<String> getAllBrands() {
        List<String> brands = new ArrayList<>();
        String sql = "SELECT DISTINCT brand FROM products WHERE status = 1 ORDER BY brand ASC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                brands.add(rs.getString("brand"));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return brands;
    }

    // ========================= INSERT / UPDATE / DELETE =========================

    /**
     * Thêm sản phẩm mới. GIAI ĐOẠN 2: Bổ sung model_3d.
     */
    public boolean insertProduct(Product p) {
        String sql = "INSERT INTO products (category_id, name, slug, brand, price, sale_price, stock, image, short_desc, description, specs, is_featured, is_hot_sale, status, model_3d) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, p.getCategoryId());
            ps.setString(2, p.getName());
            ps.setString(3, p.getSlug());
            ps.setString(4, p.getBrand());
            ps.setBigDecimal(5, p.getPrice());
            ps.setBigDecimal(6, p.getSalePrice());
            ps.setInt(7, p.getStock());
            ps.setString(8, p.getImage());
            ps.setString(9, p.getShortDesc());
            ps.setString(10, p.getDescription());
            ps.setString(11, p.getSpecs());
            ps.setInt(12, p.getIsFeatured());
            ps.setInt(13, p.getIsHotSale());
            ps.setInt(14, p.getStatus());
            ps.setString(15, p.getModel3d()); // GIAI ĐOẠN 2
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        p.setId(keys.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /**
     * Cập nhật sản phẩm. GIAI ĐOẠN 2: Bổ sung model_3d.
     */
    public boolean updateProduct(Product p) {
        String sql = "UPDATE products SET category_id = ?, name = ?, slug = ?, brand = ?, price = ?, sale_price = ?, stock = ?, image = ?, short_desc = ?, description = ?, specs = ?, is_featured = ?, is_hot_sale = ?, status = ?, model_3d = ? WHERE id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, p.getCategoryId());
            ps.setString(2, p.getName());
            ps.setString(3, p.getSlug());
            ps.setString(4, p.getBrand());
            ps.setBigDecimal(5, p.getPrice());
            ps.setBigDecimal(6, p.getSalePrice());
            ps.setInt(7, p.getStock());
            ps.setString(8, p.getImage());
            ps.setString(9, p.getShortDesc());
            ps.setString(10, p.getDescription());
            ps.setString(11, p.getSpecs());
            ps.setInt(12, p.getIsFeatured());
            ps.setInt(13, p.getIsHotSale());
            ps.setInt(14, p.getStatus());
            ps.setString(15, p.getModel3d()); // GIAI ĐOẠN 2
            ps.setInt(16, p.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /**
     * Xóa sản phẩm theo ID.
     */
    public boolean deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /**
     * Đếm tổng số sản phẩm.
     */
    public int countProducts() {
        String sql = "SELECT COUNT(*) FROM products";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}

package com.cellphones.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.Locale;

/**
 * Product Model - Đại diện cho một sản phẩm trong hệ thống CellphoneX.
 * Bổ sung trường model_3d để lưu Sketchfab Model ID hoặc Embed URL.
 */
public class Product implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private int categoryId;
    private String name;
    private String slug;
    private String brand;
    private BigDecimal price;
    private BigDecimal salePrice;
    private int stock;
    private String image;
    private String shortDesc;
    private String description;
    private String specs;
    private int isFeatured;
    private int isHotSale;
    private int soldQuantity;
    private int viewCount;
    private int status;
    private Timestamp createdAt;

    // Trường bổ sung từ JOIN
    private String categoryName;

    // ===== GIAI ĐOẠN 2: Trường mô hình 3D Sketchfab =====
    private String model3d;

    // Constructor mặc định
    public Product() {
    }

    // Constructor đầy đủ (giữ nguyên chữ ký gốc để không phá vỡ code hiện tại)
    public Product(int id, int categoryId, String name, String slug, String brand,
                   BigDecimal price, BigDecimal salePrice, int stock, String image,
                   String shortDesc, String description, String specs,
                   int isFeatured, int isHotSale, int soldQuantity, int viewCount,
                   int status, Timestamp createdAt) {
        this.id = id;
        this.categoryId = categoryId;
        this.name = name;
        this.slug = slug;
        this.brand = brand;
        this.price = price;
        this.salePrice = salePrice;
        this.stock = stock;
        this.image = image;
        this.shortDesc = shortDesc;
        this.description = description;
        this.specs = specs;
        this.isFeatured = isFeatured;
        this.isHotSale = isHotSale;
        this.soldQuantity = soldQuantity;
        this.viewCount = viewCount;
        this.status = status;
        this.createdAt = createdAt;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getSlug() { return slug; }
    public void setSlug(String slug) { this.slug = slug; }

    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }

    public BigDecimal getPrice() { return price; }
    public void setPrice(BigDecimal price) { this.price = price; }

    public BigDecimal getSalePrice() { return salePrice; }
    public void setSalePrice(BigDecimal salePrice) { this.salePrice = salePrice; }

    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public String getShortDesc() { return shortDesc; }
    public void setShortDesc(String shortDesc) { this.shortDesc = shortDesc; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getSpecs() { return specs; }
    public void setSpecs(String specs) { this.specs = specs; }

    public int getIsFeatured() { return isFeatured; }
    public void setIsFeatured(int isFeatured) { this.isFeatured = isFeatured; }

    public int getIsHotSale() { return isHotSale; }
    public void setIsHotSale(int isHotSale) { this.isHotSale = isHotSale; }

    public int getSoldQuantity() { return soldQuantity; }
    public void setSoldQuantity(int soldQuantity) { this.soldQuantity = soldQuantity; }

    public int getViewCount() { return viewCount; }
    public void setViewCount(int viewCount) { this.viewCount = viewCount; }

    public int getStatus() { return status; }
    public void setStatus(int status) { this.status = status; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }

    // ===== GIAI ĐOẠN 2: Getter/Setter cho model_3d =====
    public String getModel3d() { return model3d; }
    public void setModel3d(String model3d) { this.model3d = model3d; }

    // Utility: Format giá tiền theo chuẩn Việt Nam
    public String getFormattedPrice() {
        if (price == null) return "0₫";
        DecimalFormatSymbols symbols = new DecimalFormatSymbols(new Locale("vi", "VN"));
        symbols.setGroupingSeparator('.');
        DecimalFormat formatter = new DecimalFormat("#,###", symbols);
        return formatter.format(price) + "₫";
    }

    public String getFormattedSalePrice() {
        if (salePrice == null) return "0₫";
        DecimalFormatSymbols symbols = new DecimalFormatSymbols(new Locale("vi", "VN"));
        symbols.setGroupingSeparator('.');
        DecimalFormat formatter = new DecimalFormat("#,###", symbols);
        return formatter.format(salePrice) + "₫";
    }

    // Tính % giảm giá
    public int getDiscountPercent() {
        if (price == null || salePrice == null || price.compareTo(BigDecimal.ZERO) <= 0) {
            return 0;
        }
        if (salePrice.compareTo(price) >= 0) {
            return 0;
        }
        return (int) Math.round((1.0 - salePrice.doubleValue() / price.doubleValue()) * 100);
    }
}

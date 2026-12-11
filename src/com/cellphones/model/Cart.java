package com.cellphones.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.LinkedHashMap;
import java.util.Map;

public class Cart implements Serializable {
    private static final long serialVersionUID = 1L;

    private final Map<Integer, CartItem> items = new LinkedHashMap<>();
    private String couponCode;
    private int discountPercent;

    public Map<Integer, CartItem> getItems() {
        return items;
    }

    public String getCouponCode() { return couponCode; }
    public void setCouponCode(String couponCode) { this.couponCode = couponCode; }

    public int getDiscountPercent() { return discountPercent; }
    public void setDiscountPercent(int discountPercent) { this.discountPercent = discountPercent; }

    public void addItem(Product product, int quantity) {
        if (product == null || quantity <= 0) return;
        CartItem existing = items.get(product.getId());
        if (existing != null) {
            int newQty = Math.min(existing.getQuantity() + quantity, Math.max(1, product.getStock()));
            existing.setQuantity(newQty);
        } else {
            int qty = Math.min(quantity, Math.max(1, product.getStock()));
            items.put(product.getId(), new CartItem(product, qty));
        }
    }

    public void updateItem(int productId, int quantity) {
        if (quantity <= 0) {
            items.remove(productId);
        } else {
            CartItem item = items.get(productId);
            if (item != null) {
                int maxStock = Math.max(1, item.getProduct().getStock());
                item.setQuantity(Math.min(quantity, maxStock));
            }
        }
    }

    public void removeItem(int productId) {
        items.remove(productId);
    }

    public void clear() {
        items.clear();
        couponCode = null;
        discountPercent = 0;
    }

    public boolean applyCoupon(String code) {
        if (code == null || code.trim().isEmpty()) {
            this.couponCode = null;
            this.discountPercent = 0;
            return false;
        }
        String normalized = code.trim().toUpperCase();
        if ("CELLPHONES".equals(normalized)) {
            this.couponCode = normalized;
            this.discountPercent = 5;
            return true;
        } else if ("VIP10".equals(normalized)) {
            this.couponCode = normalized;
            this.discountPercent = 10;
            return true;
        }
        return false;
    }

    public int getTotalQuantity() {
        int total = 0;
        for (CartItem item : items.values()) {
            total += item.getQuantity();
        }
        return total;
    }

    public BigDecimal getSubtotalAmount() {
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : items.values()) {
            total = total.add(item.getSubtotal());
        }
        return total;
    }

    public BigDecimal getDiscountAmount() {
        if (discountPercent <= 0) return BigDecimal.ZERO;
        return getSubtotalAmount()
                .multiply(BigDecimal.valueOf(discountPercent))
                .divide(BigDecimal.valueOf(100), 0, RoundingMode.HALF_UP);
    }

    public BigDecimal getTotalAmount() {
        BigDecimal total = getSubtotalAmount().subtract(getDiscountAmount());
        return total.compareTo(BigDecimal.ZERO) < 0 ? BigDecimal.ZERO : total;
    }

    private String formatCurrency(BigDecimal amount) {
        DecimalFormatSymbols symbols = new DecimalFormatSymbols();
        symbols.setGroupingSeparator('.');
        DecimalFormat df = new DecimalFormat("#,###", symbols);
        return df.format(amount) + "₫";
    }

    public String getFormattedSubtotalAmount() { return formatCurrency(getSubtotalAmount()); }
    public String getFormattedDiscountAmount() { return formatCurrency(getDiscountAmount()); }
    public String getFormattedTotalAmount() { return formatCurrency(getTotalAmount()); }
}

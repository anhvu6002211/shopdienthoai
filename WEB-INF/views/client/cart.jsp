<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng của bạn - CellphoneX</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

    <!-- Header -->
    <jsp:include page="/WEB-INF/views/common/header.jsp" />

    <main class="container">
        
        <div style="padding: 20px 0 10px;">
            <h1 style="font-size: 22px; font-weight: 700; display: flex; align-items: center; gap: 8px;">
                <span class="material-symbols-outlined" style="font-size: 26px; color: var(--primary);">shopping_cart</span>
                <span>GIỎ HÀNG CỦA BẠN</span>
                <span style="font-size: 14px; font-weight: 500; color: var(--text-muted);">(${sessionScope.cart != null ? sessionScope.cart.totalQuantity : 0} sản phẩm)</span>
            </h1>
        </div>

        <c:choose>
            <c:when test="${sessionScope.cart != null && not empty sessionScope.cart.items}">
                <div class="cart-layout">
                    
                    <!-- Left: Items List -->
                    <div class="cart-items-box">
                        <div style="display: flex; justify-content: space-between; align-items: center; padding-bottom: 12px; border-bottom: 1px solid var(--border-light); margin-bottom: 8px;">
                            <span style="font-size: 14px; font-weight: 600; color: var(--text-muted);">Sản phẩm được chọn</span>
                            <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin: 0;">
                                <input type="hidden" name="action" value="clear">
                                <button type="submit" style="background: none; border: none; color: var(--danger); font-size: 13px; font-weight: 500; cursor: pointer; display: flex; align-items: center; gap: 4px;">
                                    <span class="material-symbols-outlined" style="font-size: 16px;">delete_sweep</span>
                                    <span>Xóa tất cả</span>
                                </button>
                            </form>
                        </div>

                        <c:forEach var="entry" items="${sessionScope.cart.items}">
                            <c:set var="item" value="${entry.value}" />
                            <div class="cart-item-row">
                                <img src="${item.product.image}" alt="${item.product.name}" class="cart-item-img">
                                
                                <div class="cart-item-info">
                                    <a href="${pageContext.request.contextPath}/product?id=${item.product.id}" style="font-size: 15px; font-weight: 600; color: var(--text-main); margin-bottom: 6px; display: block;">
                                        ${item.product.name}
                                    </a>
                                    <div style="font-size: 14px; font-weight: 700; color: var(--primary); margin-bottom: 8px;">
                                        ${item.product.formattedSalePrice}
                                    </div>
                                    
                                    <!-- Quantity form -->
                                    <form action="${pageContext.request.contextPath}/cart" method="POST" style="display: flex; align-items: center; gap: 16px; margin: 0;">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="${item.product.id}">
                                        
                                        <div class="qty-control">
                                            <button type="submit" name="quantity" value="${item.quantity - 1}" class="qty-btn">-</button>
                                            <input type="text" readonly value="${item.quantity}" class="qty-input">
                                            <button type="submit" name="quantity" value="${item.quantity + 1}" class="qty-btn" ${item.quantity >= item.product.stock ? 'disabled' : ''}>+</button>
                                        </div>

                                        <span style="font-size: 13px; color: var(--text-muted);">
                                            Thành tiền: <strong style="color: var(--text-main);">${item.formattedSubtotal}</strong>
                                        </span>
                                    </form>
                                </div>

                                <!-- Remove Single Item -->
                                <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin: 0;">
                                    <input type="hidden" name="action" value="remove">
                                    <input type="hidden" name="productId" value="${item.product.id}">
                                    <button type="submit" title="Xóa sản phẩm" style="background: none; border: none; color: var(--text-light); cursor: pointer; padding: 6px; border-radius: 50%;">
                                        <span class="material-symbols-outlined">close</span>
                                    </button>
                                </form>
                            </div>
                        </c:forEach>

                        <div style="margin-top: 20px;">
                            <a href="${pageContext.request.contextPath}/category" style="font-size: 13px; font-weight: 600; color: var(--primary); display: flex; align-items: center; gap: 6px;">
                                <span class="material-symbols-outlined">arrow_back</span>
                                <span>Tiếp tục mua sắm thêm sản phẩm khác</span>
                            </a>
                        </div>
                    </div>

                    <!-- Right: Summary Box & Coupon -->
                    <div>
                        <div class="cart-summary-box">
                            <h3 style="font-size: 16px; font-weight: 700; margin-bottom: 16px; padding-bottom: 8px; border-bottom: 1px solid var(--border-light);">
                                Thông tin đơn hàng
                            </h3>

                            <!-- Coupon form -->
                            <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin-bottom: 20px;">
                                <input type="hidden" name="action" value="coupon">
                                <label style="font-size: 13px; font-weight: 600; color: var(--text-muted); display: block; margin-bottom: 6px;">Mã khuyến mãi / Voucher:</label>
                                <div style="display: flex; gap: 8px;">
                                    <input type="text" name="couponCode" placeholder="Nhập CELLPHONES hoặc VIP10" value="${sessionScope.cart.couponCode}" 
                                           style="flex: 1; padding: 8px 12px; border: 1px solid var(--border-light); border-radius: var(--radius-sm); font-size: 13px; text-transform: uppercase;">
                                    <button type="submit" style="background: #1f2937; color: #fff; border: none; padding: 8px 14px; border-radius: var(--radius-sm); font-size: 13px; font-weight: 600; cursor: pointer;">
                                        Áp dụng
                                    </button>
                                </div>
                            </form>

                            <!-- Breakdown -->
                            <div style="display: flex; justify-content: space-between; margin-bottom: 10px; font-size: 14px;">
                                <span style="color: var(--text-muted);">Tổng tiền hàng:</span>
                                <span style="font-weight: 600;">${sessionScope.cart.formattedSubtotalAmount}</span>
                            </div>

                            <c:if test="${sessionScope.cart.discountPercent > 0}">
                                <div style="display: flex; justify-content: space-between; margin-bottom: 10px; font-size: 14px; color: var(--success);">
                                    <span>Giảm giá voucher (${sessionScope.cart.couponCode}):</span>
                                    <span style="font-weight: 600;">-${sessionScope.cart.formattedDiscountAmount}</span>
                                </div>
                            </c:if>

                            <div style="display: flex; justify-content: space-between; margin-bottom: 16px; font-size: 14px;">
                                <span style="color: var(--text-muted);">Phí vận chuyển:</span>
                                <span style="color: var(--success); font-weight: 600;">Miễn phí (Toàn quốc)</span>
                            </div>

                            <div style="display: flex; justify-content: space-between; margin-bottom: 24px; padding-top: 14px; border-top: 1px dashed var(--border-light); font-size: 18px;">
                                <span style="font-weight: 700;">Tổng thanh toán:</span>
                                <span style="font-weight: 800; color: var(--primary); font-size: 22px;">${sessionScope.cart.formattedTotalAmount}</span>
                            </div>

                            <!-- Checkout button -->
                            <a href="${pageContext.request.contextPath}/checkout" class="btn-buy-now" style="display: block; text-align: center; text-decoration: none;">
                                TIẾN HÀNH ĐẶT HÀNG
                            </a>

                            <div style="text-align: center; font-size: 12px; color: var(--text-muted); margin-top: 12px;">
                                🔒 Giao dịch bảo mật &amp; Hỗ trợ thanh toán VietQR 24/7
                            </div>
                        </div>
                    </div>

                </div>
            </c:when>

            <c:otherwise>
                <div style="background: var(--cyber-card); padding: 70px 20px; text-align: center; border-radius: 12px; border: 1px solid var(--cyber-border); margin: 30px 0;">
                    <span class="material-symbols-outlined" style="font-size: 68px; color: var(--text-light); margin-bottom: 16px;">remove_shopping_cart</span>
                    <h2 style="font-size: 20px; font-weight: 700; margin-bottom: 8px;">Giỏ hàng của bạn đang trống</h2>
                    <p style="color: var(--text-muted); font-size: 14px; margin-bottom: 24px;">Hãy chọn các sản phẩm công nghệ tuyệt vời tại CellphoneX bạn nhé!</p>
                    <a href="${pageContext.request.contextPath}/home" class="btn-buy-now" style="display: inline-block; padding: 12px 28px;">
                        MUA SẮM NGAY
                    </a>
                </div>
            </c:otherwise>
        </c:choose>

    </main>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />

</body>
</html>

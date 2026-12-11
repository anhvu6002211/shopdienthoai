<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán đơn hàng - CellphoneX</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

    <!-- Header -->
    <jsp:include page="/WEB-INF/views/common/header.jsp" />

    <main class="container">
        
        <div style="padding: 24px 0 12px;">
            <h1 style="font-size: 22px; font-weight: 700; display: flex; align-items: center; gap: 8px;">
                <span class="material-symbols-outlined" style="color: var(--primary);">payments</span>
                <span>THANH TOÁN ĐƠN HÀNG</span>
            </h1>
        </div>

        <c:if test="${not empty errorMessage}">
            <div style="background: #fef2f2; border: 1px solid #fecaca; border-radius: 8px; padding: 12px 16px; color: var(--danger); font-size: 14px; margin-bottom: 20px; display: flex; align-items: center; gap: 8px;">
                <span class="material-symbols-outlined">error</span>
                <span>${errorMessage}</span>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/checkout" method="POST">
            <div class="cart-layout">
                
                <!-- Left: Customer Information & Payment Method -->
                <div class="cart-items-box">
                    <h3 style="font-size: 16px; font-weight: 700; margin-bottom: 18px; padding-bottom: 8px; border-bottom: 1px solid var(--border-light); display: flex; align-items: center; gap: 6px;">
                        <span class="material-symbols-outlined" style="color: var(--primary);">person_pin</span>
                        <span>1. Thông tin người nhận hàng</span>
                    </h3>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 16px;">
                        <div>
                            <label style="font-size: 13px; font-weight: 600; display: block; margin-bottom: 6px;">Họ và tên người nhận (*):</label>
                            <input type="text" name="customerName" required placeholder="Ví dụ: Nguyễn Văn An" 
                                   value="${currentUser != null ? currentUser.fullName : param.customerName}" 
                                   style="width: 100%; padding: 10px 14px; border: 1px solid var(--border-light); border-radius: var(--radius-sm); font-size: 14px;">
                        </div>

                        <div>
                            <label style="font-size: 13px; font-weight: 600; display: block; margin-bottom: 6px;">Số điện thoại (*):</label>
                            <input type="tel" name="customerPhone" required placeholder="Ví dụ: 0912345678" 
                                   value="${currentUser != null ? currentUser.phone : param.customerPhone}" 
                                   style="width: 100%; padding: 10px 14px; border: 1px solid var(--border-light); border-radius: var(--radius-sm); font-size: 14px;">
                        </div>
                    </div>

                    <div style="margin-bottom: 16px;">
                        <label style="font-size: 13px; font-weight: 600; display: block; margin-bottom: 6px;">Email nhận hóa đơn:</label>
                        <input type="email" name="customerEmail" placeholder="Ví dụ: an.nguyen@gmail.com" 
                               value="${currentUser != null ? currentUser.email : param.customerEmail}" 
                               style="width: 100%; padding: 10px 14px; border: 1px solid var(--border-light); border-radius: var(--radius-sm); font-size: 14px;">
                    </div>

                    <div style="margin-bottom: 16px;">
                        <label style="font-size: 13px; font-weight: 600; display: block; margin-bottom: 6px;">Địa chỉ giao hàng chi tiết (*):</label>
                        <input type="text" name="shippingAddress" required placeholder="Số nhà, tên đường, phường/xã, quận/huyện, tỉnh/thành phố" 
                               value="${currentUser != null ? currentUser.address : param.shippingAddress}" 
                               style="width: 100%; padding: 10px 14px; border: 1px solid var(--border-light); border-radius: var(--radius-sm); font-size: 14px;">
                    </div>

                    <div style="margin-bottom: 24px;">
                        <label style="font-size: 13px; font-weight: 600; display: block; margin-bottom: 6px;">Ghi chú đơn hàng (Tùy chọn):</label>
                        <textarea name="note" rows="2" placeholder="Ví dụ: Giao hàng giờ hành chính, gọi trước khi giao..." 
                                  style="width: 100%; padding: 10px 14px; border: 1px solid var(--border-light); border-radius: var(--radius-sm); font-size: 14px;">${param.note}</textarea>
                    </div>

                    <h3 style="font-size: 16px; font-weight: 700; margin-bottom: 18px; padding-bottom: 8px; border-bottom: 1px solid var(--border-light); display: flex; align-items: center; gap: 6px;">
                        <span class="material-symbols-outlined" style="color: var(--primary);">credit_card</span>
                        <span>2. Phương thức thanh toán</span>
                    </h3>

                    <div style="display: flex; flex-direction: column; gap: 12px;">
                        <label style="display: flex; align-items: flex-start; gap: 12px; padding: 14px 16px; border: 1px solid var(--border-light); border-radius: var(--radius-md); cursor: pointer; transition: border-color 0.2s;">
                            <input type="radio" name="paymentMethod" value="COD" checked style="margin-top: 3px;">
                            <div>
                                <div style="font-size: 14px; font-weight: 600;">Thanh toán khi nhận hàng (COD)</div>
                                <div style="font-size: 12px; color: var(--text-muted); margin-top: 2px;">Nhận hàng kiểm tra xong mới trả tiền mặt cho nhân viên giao hàng.</div>
                            </div>
                        </label>

                        <label style="display: flex; align-items: flex-start; gap: 12px; padding: 14px 16px; border: 1px solid var(--cyber-border); background: var(--cyber-surface); border-radius: var(--radius-md); cursor: pointer; transition: border-color 0.2s;">
                            <input type="radio" name="paymentMethod" value="BANK_TRANSFER" style="margin-top: 3px;">
                            <div>
                                <div style="font-size: 14px; font-weight: 600; color: #1e40af; display: flex; align-items: center; gap: 6px;">
                                    <span>Chuyển khoản VietQR Ngân hàng (Khuyên dùng)</span>
                                    <span class="badge-discount" style="background: #2563eb;">Miễn phí</span>
                                </div>
                                <div style="font-size: 12px; color: var(--text-muted); margin-top: 2px;">Hệ thống tạo mã VietQR tự động, quét là xong - Không cần nhập số tài khoản &amp; nội dung thủ công.</div>
                            </div>
                        </label>
                    </div>
                </div>

                <!-- Right: Order Items Summary & Confirm -->
                <div>
                    <div class="cart-summary-box">
                        <h3 style="font-size: 16px; font-weight: 700; margin-bottom: 14px; padding-bottom: 8px; border-bottom: 1px solid var(--border-light);">
                            Đơn hàng (${sessionScope.cart.totalQuantity} món)
                        </h3>

                        <div style="max-height: 240px; overflow-y: auto; margin-bottom: 16px;">
                            <c:forEach var="entry" items="${sessionScope.cart.items}">
                                <c:set var="item" value="${entry.value}" />
                                <div style="display: flex; align-items: center; gap: 10px; padding: 8px 0; border-bottom: 1px solid #f3f4f6;">
                                    <img src="${item.product.image}" style="width: 44px; height: 44px; object-fit: contain; border-radius: 4px; border: 1px solid var(--border-light);">
                                    <div style="flex: 1;">
                                        <div style="font-size: 13px; font-weight: 600; line-height: 1.3; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 1; -webkit-box-orient: vertical;">
                                            ${item.product.name}
                                        </div>
                                        <div style="font-size: 12px; color: var(--text-muted);">Số lượng: ${item.quantity} x ${item.product.formattedSalePrice}</div>
                                    </div>
                                    <div style="font-size: 13px; font-weight: 700; color: var(--primary);">
                                        ${item.formattedSubtotal}
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <!-- Price summary -->
                        <div style="display: flex; justify-content: space-between; margin-bottom: 8px; font-size: 13px;">
                            <span style="color: var(--text-muted);">Tạm tính:</span>
                            <span style="font-weight: 600;">${sessionScope.cart.formattedSubtotalAmount}</span>
                        </div>

                        <c:if test="${sessionScope.cart.discountPercent > 0}">
                            <div style="display: flex; justify-content: space-between; margin-bottom: 8px; font-size: 13px; color: var(--success);">
                                <span>Giảm giá (${sessionScope.cart.couponCode}):</span>
                                <span style="font-weight: 600;">-${sessionScope.cart.formattedDiscountAmount}</span>
                            </div>
                        </c:if>

                        <div style="display: flex; justify-content: space-between; margin-bottom: 14px; font-size: 13px;">
                            <span style="color: var(--text-muted);">Vận chuyển:</span>
                            <span style="color: var(--success); font-weight: 600;">0₫ (Miễn phí)</span>
                        </div>

                        <div style="display: flex; justify-content: space-between; margin-bottom: 20px; padding-top: 12px; border-top: 1px dashed var(--border-light); font-size: 16px;">
                            <span style="font-weight: 700;">Tổng thanh toán:</span>
                            <span style="font-weight: 800; color: var(--primary); font-size: 20px;">${sessionScope.cart.formattedTotalAmount}</span>
                        </div>

                        <button type="submit" class="btn-buy-now" style="width: 100%;">
                            XÁC NHẬN ĐẶT HÀNG
                        </button>
                    </div>
                </div>

            </div>
        </form>

    </main>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />

</body>
</html>

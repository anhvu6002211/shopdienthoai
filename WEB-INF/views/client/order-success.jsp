<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Đặt hàng thành công - CellphoneX</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
            </head>

            <body>

                <!-- Header -->
                <jsp:include page="/WEB-INF/views/common/header.jsp" />

                <main class="container">

                    <div
                        style="max-width: 680px; margin: 40px auto; background: var(--cyber-card); padding: 36px; border-radius: var(--radius-md); box-shadow: var(--card-glow); border: 1px solid var(--cyber-border); text-align: center;">

                        <div
                            style="width: 72px; height: 72px; background: #ecfdf5; color: var(--success); border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px;">
                            <span class="material-symbols-outlined" style="font-size: 42px;">check_circle</span>
                        </div>

                        <h1 style="font-size: 24px; font-weight: 800; color: var(--text-main); margin-bottom: 8px;">
                            ĐẶT HÀNG THÀNH CÔNG!
                        </h1>
                        <p style="color: var(--text-muted); font-size: 14px; margin-bottom: 24px;">
                            Cảm ơn bạn đã mua hàng tại CellphoneX. Mã đơn hàng của bạn là:
                            <strong style="color: var(--primary); font-size: 16px;">${order.orderCode}</strong>
                        </p>

                        <!-- Dynamic VietQR Banking Section -->
                        <c:if test="${not empty qrPaymentUrl}">
                            <div class="qr-payment-card">
                                <div style="font-size: 15px; font-weight: 700; color: #166534; margin-bottom: 8px;">
                                    📲 QUÉT MÃ VIETQR ĐỂ HOÀN TẤT THANH TOÁN
                                </div>
                                <p style="font-size: 13px; color: #15803d; margin-bottom: 12px;">
                                    Mở ứng dụng ngân hàng bất kỳ (Vietcombank, MB, Techcombank, VPBank...) và quét mã
                                    bên dưới:
                                </p>
                                <img src="${qrPaymentUrl}" alt="VietQR Payment" class="qr-image">

                                <div
                                    style="background: var(--cyber-surface); border-radius: 8px; padding: 12px; font-size: 13px; text-align: left; max-width: 400px; margin: 0 auto; border: 1px solid var(--cyber-border);">
                                    <div>Ngân hàng thụ hưởng: <strong>MB Bank (Quân Đội)</strong></div>
                                    <div>Số tài khoản: <strong>0988888888</strong></div>
                                    <div>Chủ tài khoản: <strong>CONG TY CONG NGHE CELLPHONES</strong></div>
                                    <div>Số tiền: <strong
                                            style="color: var(--primary); font-size: 14px;">${order.formattedTotalAmount}</strong>
                                    </div>
                                    <div>Nội dung chuyển khoản: <strong
                                            style="color: var(--primary);">${order.orderCode}</strong></div>
                                </div>
                            </div>
                        </c:if>

                        <!-- Order info summary -->
                        <div
                            style="text-align: left; background: var(--cyber-surface); border-radius: var(--radius-sm); padding: 18px; margin-bottom: 28px; font-size: 13px; line-height: 1.8; border: 1px solid var(--cyber-border-dim);">
                            <div><strong>Người nhận:</strong> ${order.customerName} - ${order.customerPhone}</div>
                            <div><strong>Địa chỉ nhận hàng:</strong> ${order.shippingAddress}</div>
                            <div><strong>Phương thức thanh toán:</strong> ${order.paymentMethod == 'COD' ? 'Thanh toán
                                khi nhận hàng (COD)' : 'Chuyển khoản VietQR'}</div>
                            <div><strong>Tổng tiền thanh toán:</strong> <strong
                                    style="color: var(--primary); font-size: 15px;">${order.formattedTotalAmount}</strong>
                            </div>
                            <div><strong>Trạng thái:</strong> <span
                                    class="badge ${order.statusBadgeClass}">${order.statusDisplayName}</span></div>
                        </div>

                        <div style="display: flex; gap: 14px; justify-content: center;">
                            <a href="${pageContext.request.contextPath}/home" class="btn-buy-now"
                                style="padding: 10px 24px; font-size: 14px;">
                                Tiếp tục mua hàng
                            </a>
                            <a href="${pageContext.request.contextPath}/lookup-order?code=${order.orderCode}"
                                class="btn-add-cart" style="padding: 10px 24px; font-size: 14px;">
                                Xem chi tiết đơn hàng
                            </a>
                        </div>

                    </div>

                </main>

                <!-- Footer -->
                <jsp:include page="/WEB-INF/views/common/footer.jsp" />

            </body>

            </html>
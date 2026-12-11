<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Đơn hàng của tôi - CellphoneX</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
            </head>

            <body>

                <!-- Header -->
                <jsp:include page="/WEB-INF/views/common/header.jsp" />

                <main class="container">

                    <div style="padding: 24px 0 16px;">
                        <h1 style="font-size: 22px; font-weight: 700; display: flex; align-items: center; gap: 8px;">
                            <span class="material-symbols-outlined" style="color: var(--primary);">receipt_long</span>
                            <span>LỊCH SỬ ĐƠN HÀNG CỦA BẠN</span>
                        </h1>
                    </div>

                    <c:choose>
                        <c:when test="${not empty orders}">
                            <div style="display: flex; flex-direction: column; gap: 16px; margin-bottom: 40px;">
                                <c:forEach var="o" items="${orders}">
                                    <div
                                        style="background: var(--cyber-card); border-radius: var(--radius-md); padding: 20px; box-shadow: var(--card-glow); border: 1px solid var(--cyber-border);">
                                        <div
                                            style="display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #f3f4f6; padding-bottom: 12px; margin-bottom: 12px; flex-wrap: wrap; gap: 10px;">
                                            <div>
                                                <strong
                                                    style="color: var(--primary); font-size: 15px;">${o.orderCode}</strong>
                                                <span
                                                    style="font-size: 13px; color: var(--text-muted); margin-left: 12px;">Ngày
                                                    đặt: ${o.createdAt}</span>
                                            </div>
                                            <div>
                                                <span class="badge ${o.statusBadgeClass}">${o.statusDisplayName}</span>
                                            </div>
                                        </div>

                                        <div style="margin-bottom: 14px;">
                                            <c:forEach var="item" items="${o.items}">
                                                <div
                                                    style="display: flex; align-items: center; justify-content: space-between; padding: 6px 0;">
                                                    <div style="display: flex; align-items: center; gap: 10px;">
                                                        <img src="${item.productImage}"
                                                            style="width: 36px; height: 36px; object-fit: contain; border-radius: 4px; border: 1px solid var(--border-light);">
                                                        <span style="font-size: 13px;">${item.productName}
                                                            (x${item.quantity})</span>
                                                    </div>
                                                    <span
                                                        style="font-size: 13px; font-weight: 600;">${item.formattedTotal}</span>
                                                </div>
                                            </c:forEach>
                                        </div>

                                        <div
                                            style="display: flex; justify-content: space-between; align-items: center; border-top: 1px solid #f3f4f6; padding-top: 12px;">
                                            <span style="font-size: 13px; color: var(--text-muted);">
                                                Thanh toán: <strong>${o.paymentMethod}</strong> (${o.paymentStatus})
                                            </span>
                                            <div style="font-size: 15px; font-weight: 700;">
                                                Tổng cộng: <span
                                                    style="color: var(--primary); font-size: 17px;">${o.formattedTotalAmount}</span>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div
                                style="background: var(--cyber-card); padding: 60px 20px; text-align: center; border-radius: 12px; border: 1px solid var(--cyber-border); margin: 30px 0;">
                                <span class="material-symbols-outlined"
                                    style="font-size: 54px; color: var(--text-light); margin-bottom: 12px;">inbox</span>
                                <h3 style="font-size: 18px; margin-bottom: 6px;">Bạn chưa có đơn hàng nào</h3>
                                <p style="color: var(--text-muted); font-size: 13px; margin-bottom: 20px;">Hãy dạo qua
                                    các sản phẩm nổi bật của CellphoneX và lựa chọn món đồ yêu thích nhé!</p>
                                <a href="${pageContext.request.contextPath}/home" class="btn-buy-now"
                                    style="display: inline-block; padding: 10px 24px; font-size: 14px;">
                                    Khám phá sản phẩm
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>

                </main>

                <!-- Footer -->
                <jsp:include page="/WEB-INF/views/common/footer.jsp" />

            </body>

            </html>
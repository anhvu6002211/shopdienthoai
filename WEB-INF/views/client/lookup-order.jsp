<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Tra cứu thông tin đơn hàng - CellphoneX</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
            </head>

            <body>

                <!-- Header -->
                <jsp:include page="/WEB-INF/views/common/header.jsp" />

                <main class="container">

                    <div style="max-width: 650px; margin: 36px auto;">

                        <div
                            style="background: var(--cyber-card); padding: 28px; border-radius: var(--radius-md); box-shadow: var(--card-glow); border: 1px solid var(--cyber-border); margin-bottom: 24px;">
                            <h1
                                style="font-size: 20px; font-weight: 700; margin-bottom: 8px; display: flex; align-items: center; gap: 8px;">
                                <span class="material-symbols-outlined"
                                    style="color: var(--primary);">local_shipping</span>
                                <span>TRA CỨU TRẠNG THÁI ĐƠN HÀNG</span>
                            </h1>
                            <p style="font-size: 13px; color: var(--text-muted); margin-bottom: 20px;">
                                Nhập mã đơn hàng CellphoneX được gửi qua SMS hoặc Email để kiểm tra tình trạng xử lý và
                                hành trình giao hàng.
                            </p>

                            <form action="${pageContext.request.contextPath}/lookup-order" method="GET"
                                style="display: flex; gap: 10px;">
                                <input type="text" name="code" required placeholder="Ví dụ: CPS-20260901-01"
                                    value="${param.code}"
                                    style="flex: 1; padding: 10px 14px; border: 1px solid var(--border-light); border-radius: var(--radius-sm); font-size: 14px; text-transform: uppercase;">
                                <button type="submit" class="btn-buy-now" style="padding: 10px 20px; font-size: 14px;">
                                    Tra cứu
                                </button>
                            </form>
                        </div>

                        <!-- Result -->
                        <c:if test="${not empty param.code}">
                            <c:choose>
                                <c:when test="${not empty searchedOrder}">
                                    <div
                                        style="background: var(--cyber-card); padding: 28px; border-radius: var(--radius-md); box-shadow: var(--card-glow); border: 1px solid var(--cyber-border);">
                                        <div
                                            style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; border-bottom: 1px solid var(--border-light); padding-bottom: 12px;">
                                            <div>
                                                <h3 style="font-size: 16px; font-weight: 700;">Đơn hàng: <span
                                                        style="color: var(--primary);">${searchedOrder.orderCode}</span>
                                                </h3>
                                                <span style="font-size: 12px; color: var(--text-muted);">Ngày đặt:
                                                    ${searchedOrder.createdAt}</span>
                                            </div>
                                            <div>
                                                <span
                                                    class="badge ${searchedOrder.statusBadgeClass}">${searchedOrder.statusDisplayName}</span>
                                            </div>
                                        </div>

                                        <div style="font-size: 13px; line-height: 1.8; margin-bottom: 20px;">
                                            <div><strong>Khách hàng:</strong> ${searchedOrder.customerName}
                                                (${searchedOrder.customerPhone})</div>
                                            <div><strong>Địa chỉ nhận:</strong> ${searchedOrder.shippingAddress}</div>
                                            <div><strong>Phương thức thanh toán:</strong> ${searchedOrder.paymentMethod}
                                                (${searchedOrder.paymentStatus})</div>
                                            <div><strong>Ghi chú:</strong> ${empty searchedOrder.note ? 'Không có' :
                                                searchedOrder.note}</div>
                                        </div>

                                        <h4 style="font-size: 14px; font-weight: 700; margin-bottom: 12px;">Sản phẩm
                                            trong đơn:</h4>
                                        <div style="margin-bottom: 20px;">
                                            <c:forEach var="item" items="${searchedOrder.items}">
                                                <div
                                                    style="display: flex; align-items: center; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #f3f4f6;">
                                                    <div style="display: flex; align-items: center; gap: 10px;">
                                                        <img src="${item.productImage}"
                                                            style="width: 44px; height: 44px; object-fit: contain; border-radius: 4px; border: 1px solid var(--border-light);">
                                                        <div>
                                                            <div style="font-size: 13px; font-weight: 600;">
                                                                ${item.productName}</div>
                                                            <div style="font-size: 12px; color: var(--text-muted);">Số
                                                                lượng: ${item.quantity}</div>
                                                        </div>
                                                    </div>
                                                    <div
                                                        style="font-size: 13px; font-weight: 700; color: var(--primary);">
                                                        ${item.formattedTotal}
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>

                                        <div style="text-align: right; font-size: 16px; font-weight: 700;">
                                            Tổng tiền: <span
                                                style="color: var(--primary); font-size: 20px;">${searchedOrder.formattedTotalAmount}</span>
                                        </div>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div
                                        style="background: var(--cyber-card); padding: 40px; text-align: center; border-radius: var(--radius-md); border: 1px solid var(--cyber-border);">
                                        <span class="material-symbols-outlined"
                                            style="font-size: 48px; color: var(--text-light); margin-bottom: 10px;">search_off</span>
                                        <h3 style="font-size: 16px; margin-bottom: 6px;">Không tìm thấy mã đơn hàng
                                            "${param.code}"</h3>
                                        <p style="font-size: 13px; color: var(--text-muted);">Vui lòng kiểm tra lại mã
                                            đơn hàng hoặc liên hệ tổng đài 1800.2097 để được nhân viên hỗ trợ.</p>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </c:if>

                    </div>

                </main>

                <!-- Footer -->
                <jsp:include page="/WEB-INF/views/common/footer.jsp" />

            </body>

            </html>
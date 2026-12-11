<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="pageTitle" value="Chi Tiết Đơn Hàng #${order.orderCode}" scope="request" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} - Admin CellphoneX</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body class="admin-body">

    <!-- Sidebar -->
    <jsp:include page="/WEB-INF/views/common/admin-sidebar.jsp" />

    <div class="admin-main">
        
        <!-- Header -->
        <jsp:include page="/WEB-INF/views/common/admin-header.jsp" />

        <div class="admin-content-wrap">
            
            <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 24px;">
                
                <!-- Left: Order Items Table -->
                <div class="data-card">
                    <div class="data-card-header">
                        <h2 class="chart-title">Danh Sách Sản Phẩm Đặt Mua</h2>
                        <span class="badge ${order.statusBadgeClass}">${order.statusDisplayName}</span>
                    </div>

                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Sản phẩm</th>
                                <th>Đơn giá</th>
                                <th>Số lượng</th>
                                <th>Thành tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="item" items="${order.items}">
                                <tr>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 12px;">
                                            <img src="${item.productImage}" style="width: 44px; height: 44px; object-fit: contain; background: #fff; border-radius: 4px; padding: 2px;">
                                            <div>
                                                <div style="font-weight: 600; color: #fff;">${item.productName}</div>
                                                <div style="font-size: 11px; color: var(--stitch-text-muted);">Mã SP: #${item.productId}</div>
                                            </div>
                                        </div>
                                    </td>
                                    <td>${item.formattedPrice}</td>
                                    <td><strong>x${item.quantity}</strong></td>
                                    <td><strong style="color: #34d399;">${item.formattedTotal}</strong></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>

                    <div style="text-align: right; margin-top: 24px; padding-top: 16px; border-top: 1px solid var(--stitch-border);">
                        <div style="font-size: 14px; color: var(--stitch-text-muted); margin-bottom: 6px;">Tổng giá trị đơn hàng:</div>
                        <div style="font-size: 24px; font-weight: 800; color: #34d399;">${order.formattedTotalAmount}</div>
                    </div>
                </div>

                <!-- Right: Customer Info & Status Action Box -->
                <div>
                    <!-- Status Action Card -->
                    <div class="data-card" style="margin-bottom: 24px;">
                        <h3 class="chart-title" style="margin-bottom: 16px;">Cập Nhật Trạng Thái Đơn</h3>
                        
                        <form action="${pageContext.request.contextPath}/admin/orders" method="POST">
                            <input type="hidden" name="action" value="update_status">
                            <input type="hidden" name="orderId" value="${order.id}">
                            <input type="hidden" name="redirect" value="${pageContext.request.contextPath}/admin/orders?action=detail&id=${order.id}">

                            <div class="admin-form-group">
                                <label class="admin-form-label">Trạng thái hiện tại:</label>
                                <select name="status" class="admin-form-control">
                                    <option value="PENDING" ${order.status == 'PENDING' ? 'selected' : ''}>Chờ xác nhận (PENDING)</option>
                                    <option value="CONFIRMED" ${order.status == 'CONFIRMED' ? 'selected' : ''}>Đã xác nhận (CONFIRMED)</option>
                                    <option value="SHIPPING" ${order.status == 'SHIPPING' ? 'selected' : ''}>Đang giao hàng (SHIPPING)</option>
                                    <option value="COMPLETED" ${order.status == 'COMPLETED' ? 'selected' : ''}>Đã hoàn thành (COMPLETED)</option>
                                    <option value="CANCELLED" ${order.status == 'CANCELLED' ? 'selected' : ''}>Đã hủy (CANCELLED)</option>
                                </select>
                            </div>

                            <button type="submit" class="btn-stitch-primary" style="width: 100%; justify-content: center;">
                                <span class="material-symbols-outlined">sync</span>
                                <span>Lưu trạng thái</span>
                            </button>
                        </form>
                    </div>

                    <!-- Customer Info Card -->
                    <div class="data-card">
                        <h3 class="chart-title" style="margin-bottom: 16px;">Thông Tin Khách Hàng</h3>
                        
                        <div style="font-size: 13px; line-height: 1.8;">
                            <div><strong style="color: var(--stitch-text-muted);">Khách hàng:</strong> ${order.customerName}</div>
                            <div><strong style="color: var(--stitch-text-muted);">Số điện thoại:</strong> ${order.customerPhone}</div>
                            <div><strong style="color: var(--stitch-text-muted);">Email:</strong> ${not empty order.customerEmail ? order.customerEmail : 'Không có'}</div>
                            <div><strong style="color: var(--stitch-text-muted);">Địa chỉ nhận:</strong> ${order.shippingAddress}</div>
                            <div><strong style="color: var(--stitch-text-muted);">Phương thức:</strong> ${order.paymentMethod}</div>
                            <div>
                                <strong style="color: var(--stitch-text-muted);">Thanh toán:</strong> 
                                <span class="badge ${order.paymentStatus == 'PAID' ? 'badge-success' : 'badge-warning'}" style="font-size: 10px;">
                                    ${order.paymentStatus}
                                </span>
                            </div>
                            <div><strong style="color: var(--stitch-text-muted);">Ghi chú:</strong> ${not empty order.note ? order.note : 'Không có ghi chú'}</div>
                            <div><strong style="color: var(--stitch-text-muted);">Thời gian tạo:</strong> ${order.createdAt}</div>
                        </div>

                        <div style="margin-top: 20px; padding-top: 14px; border-top: 1px solid var(--stitch-border);">
                            <a href="${pageContext.request.contextPath}/admin/orders" style="color: var(--stitch-primary); font-size: 13px; font-weight: 600;">
                                ← Quay lại danh sách đơn hàng
                            </a>
                        </div>
                    </div>
                </div>

            </div>

        </div>

    </div>

</body>
</html>

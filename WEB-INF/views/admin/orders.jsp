<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="pageTitle" value="Quản Lý Đơn Hàng" scope="request" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý đơn hàng - Admin CellphoneX</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body class="admin-body">

    <!-- Sidebar -->
    <jsp:include page="/WEB-INF/views/common/admin-sidebar.jsp" />

    <div class="admin-main">
        
        <!-- Header -->
        <jsp:include page="/WEB-INF/views/common/admin-header.jsp" />

        <div class="admin-content-wrap">
            
            <div class="data-card">
                <div class="data-card-header">
                    <div>
                        <h2 class="chart-title">Danh Sách Đơn Hàng</h2>
                        <span style="font-size: 13px; color: var(--stitch-text-muted);">Tổng cộng: ${orders.size()} đơn đặt hàng</span>
                    </div>
                </div>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Mã đơn</th>
                            <th>Khách hàng</th>
                            <th>Địa chỉ giao hàng</th>
                            <th>Tổng tiền</th>
                            <th>Thanh toán</th>
                            <th>Trạng thái</th>
                            <th>Thời gian</th>
                            <th>Xử lý</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="o" items="${orders}">
                            <tr>
                                <td>
                                    <a href="${pageContext.request.contextPath}/admin/orders?action=detail&id=${o.id}" 
                                       style="color: var(--stitch-primary); font-weight: 700; text-decoration: underline;">
                                        ${o.orderCode}
                                    </a>
                                </td>
                                <td>
                                    <div style="font-weight: 600; color: #fff;">${o.customerName}</div>
                                    <div style="font-size: 11px; color: var(--stitch-text-muted);">${o.customerPhone}</div>
                                </td>
                                <td style="max-width: 220px; font-size: 12px; color: var(--stitch-text-muted);">
                                    ${o.shippingAddress}
                                </td>
                                <td><strong style="color: #34d399; font-size: 14px;">${o.formattedTotalAmount}</strong></td>
                                <td>
                                    <div style="font-size: 12px;">${o.paymentMethod}</div>
                                    <span class="badge ${o.paymentStatus == 'PAID' ? 'badge-success' : 'badge-warning'}" style="font-size: 10px;">
                                        ${o.paymentStatus}
                                    </span>
                                </td>
                                <td>
                                    <!-- Quick Status Update Form -->
                                    <form action="${pageContext.request.contextPath}/admin/orders" method="POST" style="margin: 0;">
                                        <input type="hidden" name="action" value="update_status">
                                        <input type="hidden" name="orderId" value="${o.id}">
                                        <select name="status" onchange="this.form.submit()" 
                                                style="background: var(--stitch-surface); color: #fff; border: 1px solid var(--stitch-border); padding: 4px 8px; border-radius: 6px; font-size: 11px; font-weight: 600;">
                                            <option value="PENDING" ${o.status == 'PENDING' ? 'selected' : ''}>Chờ xác nhận</option>
                                            <option value="CONFIRMED" ${o.status == 'CONFIRMED' ? 'selected' : ''}>Đã xác nhận</option>
                                            <option value="SHIPPING" ${o.status == 'SHIPPING' ? 'selected' : ''}>Đang giao</option>
                                            <option value="COMPLETED" ${o.status == 'COMPLETED' ? 'selected' : ''}>Hoàn thành</option>
                                            <option value="CANCELLED" ${o.status == 'CANCELLED' ? 'selected' : ''}>Đã hủy</option>
                                        </select>
                                    </form>
                                </td>
                                <td style="font-size: 12px; color: var(--stitch-text-muted);">
                                    <fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                </td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/admin/orders?action=detail&id=${o.id}" 
                                       class="btn-stitch-primary" style="font-size: 11px; padding: 4px 10px;">
                                        Xem đơn
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

        </div>

    </div>

</body>
</html>

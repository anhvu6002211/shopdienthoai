<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="pageTitle" value="Bảng Điều Khiển &amp; Thống Kê" scope="request" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - CellphoneX Stitch UI</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
    <!-- Chart.js CDN -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
</head>
<body class="admin-body">

    <!-- Sidebar -->
    <jsp:include page="/WEB-INF/views/common/admin-sidebar.jsp" />

    <!-- Main Content Area -->
    <div class="admin-main">
        
        <!-- Header -->
        <jsp:include page="/WEB-INF/views/common/admin-header.jsp" />

        <div class="admin-content-wrap">
            
            <!-- 1. KPI Cards -->
            <div class="kpi-grid">
                
                <div class="kpi-card">
                    <div class="kpi-info">
                        <div class="kpi-label">Tổng doanh thu</div>
                        <div class="kpi-value" style="color: #34d399;">${totalRevenue}</div>
                    </div>
                    <div class="kpi-icon-wrap kpi-icon-revenue">
                        <span class="material-symbols-outlined" style="font-size: 28px;">paid</span>
                    </div>
                </div>

                <div class="kpi-card">
                    <div class="kpi-info">
                        <div class="kpi-label">Tổng đơn hàng</div>
                        <div class="kpi-value">${totalOrders}</div>
                    </div>
                    <div class="kpi-icon-wrap kpi-icon-orders">
                        <span class="material-symbols-outlined" style="font-size: 28px;">shopping_bag</span>
                    </div>
                </div>

                <div class="kpi-card">
                    <div class="kpi-info">
                        <div class="kpi-label">Sản phẩm đang bán</div>
                        <div class="kpi-value">${totalProducts}</div>
                    </div>
                    <div class="kpi-icon-wrap kpi-icon-products">
                        <span class="material-symbols-outlined" style="font-size: 28px;">inventory_2</span>
                    </div>
                </div>

                <div class="kpi-card">
                    <div class="kpi-info">
                        <div class="kpi-label">Khách hàng thành viên</div>
                        <div class="kpi-value">${totalUsers}</div>
                    </div>
                    <div class="kpi-icon-wrap kpi-icon-users">
                        <span class="material-symbols-outlined" style="font-size: 28px;">group</span>
                    </div>
                </div>

            </div>

            <!-- 2. Charts Row (Doanh thu 12 tháng & Cơ cấu trạng thái đơn) -->
            <div class="charts-grid">
                
                <!-- Monthly Revenue Chart -->
                <div class="chart-card">
                    <div class="chart-header">
                        <h3 class="chart-title">Doanh Thu 12 Tháng Năm Nay</h3>
                        <span style="font-size: 12px; color: var(--stitch-text-muted);">Đơn vị: VNĐ</span>
                    </div>
                    <div class="chart-canvas-container">
                        <canvas id="monthlyRevenueChart"></canvas>
                    </div>
                </div>

                <!-- Order Status Doughnut Chart -->
                <div class="chart-card">
                    <div class="chart-header">
                        <h3 class="chart-title">Cơ Cấu Trạng Thái Đơn</h3>
                        <span class="badge badge-info">Tỷ lệ %</span>
                    </div>
                    <div class="chart-canvas-container">
                        <canvas id="orderStatusChart"></canvas>
                    </div>
                </div>

            </div>

            <!-- 3. Tables Row: Recent Orders & Top Selling Products -->
            <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 24px;">
                
                <!-- Recent Orders -->
                <div class="data-card">
                    <div class="data-card-header">
                        <h3 class="chart-title">Đơn Hàng Gần Đây</h3>
                        <a href="${pageContext.request.contextPath}/admin/orders" class="btn-stitch-primary" style="font-size: 12px; padding: 6px 12px;">
                            Xem tất cả đơn
                        </a>
                    </div>

                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Mã đơn</th>
                                <th>Khách hàng</th>
                                <th>Tổng tiền</th>
                                <th>Thanh toán</th>
                                <th>Trạng thái</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="o" items="${recentOrders}">
                                <tr>
                                    <td><strong style="color: var(--stitch-primary);">${o.orderCode}</strong></td>
                                    <td>
                                        <div><strong>${o.customerName}</strong></div>
                                        <div style="font-size: 11px; color: var(--stitch-text-muted);">${o.customerPhone}</div>
                                    </td>
                                    <td><strong style="color: #34d399;">${o.formattedTotalAmount}</strong></td>
                                    <td><span style="font-size: 12px;">${o.paymentMethod}</span></td>
                                    <td>
                                        <span class="badge ${o.statusBadgeClass}">${o.statusDisplayName}</span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/admin/orders?action=detail&id=${o.id}" 
                                           style="color: var(--stitch-primary); font-size: 12px; font-weight: 600;">
                                            Chi tiết
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Top Selling Products -->
                <div class="data-card">
                    <div class="data-card-header">
                        <h3 class="chart-title">Top Bán Chạy</h3>
                    </div>

                    <div style="display: flex; flex-direction: column; gap: 14px;">
                        <c:forEach var="tp" items="${topProducts}">
                            <div style="display: flex; align-items: center; gap: 12px; padding-bottom: 12px; border-bottom: 1px solid var(--stitch-border);">
                                <img src="${tp.image}" style="width: 44px; height: 44px; object-fit: contain; background: #fff; border-radius: 6px; padding: 2px;">
                                <div style="flex: 1;">
                                    <div style="font-size: 13px; font-weight: 600; line-height: 1.3; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 1; -webkit-box-orient: vertical;">
                                        ${tp.name}
                                    </div>
                                    <div style="font-size: 12px; color: var(--stitch-text-muted);">
                                        Đã bán: <strong style="color: #fbbf24;">${tp.soldQuantity}</strong> món
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>

            </div>

        </div>

    </div>

    <!-- Inject Chart Data from Controller to JS -->
    <script>
        window.chartMonths = ${chartMonthsJson};
        window.chartRevenues = ${chartRevenuesJson};
        window.chartStatusLabels = ${chartStatusLabelsJson};
        window.chartStatusValues = ${chartStatusValuesJson};
    </script>
    <script src="${pageContext.request.contextPath}/assets/js/admin.js"></script>

</body>
</html>

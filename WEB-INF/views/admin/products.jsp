<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="pageTitle" value="Quản Lý Sản Phẩm Công Nghệ" scope="request" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý sản phẩm - Admin CellphoneX</title>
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
                        <h2 class="chart-title">Danh Sách Sản Phẩm</h2>
                        <span style="font-size: 13px; color: var(--stitch-text-muted);">Tổng số: ${products.size()} mặt hàng trong kho</span>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin/products?action=form" class="btn-stitch-primary">
                        <span class="material-symbols-outlined">add_box</span>
                        <span>Thêm sản phẩm mới</span>
                    </a>
                </div>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Ảnh</th>
                            <th>Tên sản phẩm</th>
                            <th>Danh mục</th>
                            <th>Thương hiệu</th>
                            <th>Giá bán / Giá gốc</th>
                            <th>Kho hàng</th>
                            <th>Đặc điểm</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${products}">
                            <tr>
                                <td>
                                    <img src="${p.image}" alt="${p.name}" 
                                         style="width: 48px; height: 48px; object-fit: contain; background: #fff; border-radius: 6px; padding: 2px;">
                                </td>
                                <td>
                                    <div style="font-weight: 600; color: #fff; max-width: 220px; line-height: 1.3;">
                                        ${p.name}
                                    </div>
                                    <div style="font-size: 11px; color: var(--stitch-text-muted);">SKU: #${p.id}</div>
                                </td>
                                <td>
                                    <span class="badge" style="background: rgba(255,255,255,0.08); color: #e5e7eb;">
                                        ${p.categoryName}
                                    </span>
                                </td>
                                <td><strong>${p.brand}</strong></td>
                                <td>
                                    <div style="font-weight: 700; color: #34d399;">${p.formattedSalePrice}</div>
                                    <c:if test="${p.discountPercent > 0}">
                                        <div style="font-size: 11px; color: var(--stitch-text-muted); text-decoration: line-through;">
                                            ${p.formattedPrice} (-${p.discountPercent}%)
                                        </div>
                                    </c:if>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${p.stock > 10}">
                                            <span class="badge badge-success">${p.stock} cái</span>
                                        </c:when>
                                        <c:when test="${p.stock > 0}">
                                            <span class="badge badge-warning">${p.stock} cái</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-danger">Hết hàng</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div style="display: flex; gap: 4px; flex-wrap: wrap;">
                                        <c:if test="${p.isFeatured == 1}">
                                            <span class="badge badge-primary">Nổi bật</span>
                                        </c:if>
                                        <c:if test="${p.isHotSale == 1}">
                                            <span class="badge badge-danger">Hot Sale</span>
                                        </c:if>
                                    </div>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${p.status == 1}">
                                            <span class="badge badge-success">Đang bán</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-danger">Dừng bán</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 8px;">
                                        <a href="${pageContext.request.contextPath}/admin/products?action=form&id=${p.id}" 
                                           style="color: var(--stitch-primary); font-size: 12px; font-weight: 600;">Sửa</a>
                                        
                                        <form action="${pageContext.request.contextPath}/admin/products" method="POST" style="margin: 0;">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="${p.id}">
                                            <button type="submit" class="btn-confirm-delete" style="background: none; border: none; color: var(--stitch-danger); font-size: 12px; font-weight: 600; cursor: pointer;">
                                                Xóa
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

        </div>

    </div>

    <script src="${pageContext.request.contextPath}/assets/js/admin.js"></script>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="pageTitle" value="Quản Lý Danh Mục Sản Phẩm" scope="request" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý danh mục - Admin CellphoneX</title>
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
                        <h2 class="chart-title">Danh Sách Danh Mục</h2>
                        <span style="font-size: 13px; color: var(--stitch-text-muted);">Tổng cộng: ${categories.size()} danh mục ngành hàng</span>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin/categories?action=form" class="btn-stitch-primary">
                        <span class="material-symbols-outlined">add_circle</span>
                        <span>Thêm danh mục mới</span>
                    </a>
                </div>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Thứ tự</th>
                            <th>Icon / Hình ảnh</th>
                            <th>Tên danh mục</th>
                            <th>Đường dẫn (Slug)</th>
                            <th>Số sản phẩm</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${categories}">
                            <tr>
                                <td><strong>#${c.displayOrder}</strong></td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 8px;">
                                        <c:if test="${not empty c.icon}">
                                            <span class="material-symbols-outlined" style="color: var(--stitch-primary); font-size: 24px;">${c.icon}</span>
                                        </c:if>
                                        <c:if test="${not empty c.image}">
                                            <img src="${c.image}" style="width: 32px; height: 32px; object-fit: cover; border-radius: 4px;">
                                        </c:if>
                                    </div>
                                </td>
                                <td><strong style="color: #fff; font-size: 14px;">${c.name}</strong></td>
                                <td><code style="color: var(--stitch-info);">${c.slug}</code></td>
                                <td>
                                    <span class="badge" style="background: rgba(255,255,255,0.08); color: #fff;">
                                        ${c.productCount} sản phẩm
                                    </span>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${c.status == 1}">
                                            <span class="badge badge-success">HIỂN THỊ</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-danger">ĐANG ẨN</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 10px;">
                                        <a href="${pageContext.request.contextPath}/admin/categories?action=form&id=${c.id}" 
                                           style="color: var(--stitch-primary); font-size: 12px; font-weight: 600;">Sửa</a>
                                        
                                        <form action="${pageContext.request.contextPath}/admin/categories" method="POST" style="margin: 0;">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="${c.id}">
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

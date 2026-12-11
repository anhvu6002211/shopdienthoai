<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageTitle" value="${category != null ? 'Chỉnh Sửa Danh Mục' : 'Thêm Danh Mục Mới'}" scope="request" />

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
            
            <div class="data-card" style="max-width: 650px; margin: 0 auto;">
                <div class="data-card-header">
                    <h2 class="chart-title">${pageTitle}</h2>
                    <a href="${pageContext.request.contextPath}/admin/categories" style="color: var(--stitch-text-muted); font-size: 13px;">
                        ← Quay lại danh sách
                    </a>
                </div>

                <form action="${pageContext.request.contextPath}/admin/categories" method="POST">
                    <input type="hidden" name="action" value="save">
                    <input type="hidden" name="id" value="${category != null ? category.id : ''}">

                    <div class="admin-form-group">
                        <label class="admin-form-label">Tên danh mục (*):</label>
                        <input type="text" name="name" required class="admin-form-control" 
                               placeholder="Ví dụ: Điện thoại, Laptop..." value="${category != null ? category.name : ''}">
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">Đường dẫn thân thiện (Slug):</label>
                        <input type="text" name="slug" class="admin-form-control" 
                               placeholder="dien-thoai (Để trống để tự tạo)" value="${category != null ? category.slug : ''}">
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                        <div class="admin-form-group">
                            <label class="admin-form-label">Material Icon:</label>
                            <input type="text" name="icon" class="admin-form-control" 
                                   placeholder="phone_iphone, laptop_mac..." value="${category != null ? category.icon : 'devices'}">
                        </div>

                        <div class="admin-form-group">
                            <label class="admin-form-label">Thứ tự hiển thị:</label>
                            <input type="number" name="displayOrder" class="admin-form-control" 
                                   value="${category != null ? category.displayOrder : 0}">
                        </div>
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">URL Ảnh minh họa banner:</label>
                        <input type="url" name="image" class="admin-form-control" 
                               placeholder="https://images.unsplash.com/..." value="${category != null ? category.image : ''}">
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">Mô tả ngắn danh mục:</label>
                        <textarea name="description" rows="3" class="admin-form-control" 
                                  placeholder="Mô tả ngành hàng...">${category != null ? category.description : ''}</textarea>
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">Trạng thái hiển thị:</label>
                        <select name="status" class="admin-form-control">
                            <option value="1" ${category == null || category.status == 1 ? 'selected' : ''}>Hiển thị (Active)</option>
                            <option value="0" ${category != null && category.status == 0 ? 'selected' : ''}>Ẩn khỏi menu (Hidden)</option>
                        </select>
                    </div>

                    <div style="display: flex; gap: 12px; margin-top: 24px;">
                        <button type="submit" class="btn-stitch-primary">
                            <span class="material-symbols-outlined">save</span>
                            <span>Lưu danh mục</span>
                        </button>
                        <a href="${pageContext.request.contextPath}/admin/categories" class="btn-stitch-danger" style="text-decoration: none; padding: 10px 18px; border-radius: var(--radius-md);">
                            Hủy bỏ
                        </a>
                    </div>
                </form>
            </div>

        </div>

    </div>

</body>
</html>

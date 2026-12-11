<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageTitle" value="${user != null ? 'Chỉnh Sửa Người Dùng' : 'Thêm Người Dùng Mới'}" scope="request" />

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
                    <a href="${pageContext.request.contextPath}/admin/users" style="color: var(--stitch-text-muted); font-size: 13px;">
                        ← Quay lại danh sách
                    </a>
                </div>

                <form action="${pageContext.request.contextPath}/admin/users" method="POST">
                    <input type="hidden" name="action" value="save">
                    <input type="hidden" name="id" value="${user != null ? user.id : ''}">

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                        <div class="admin-form-group">
                            <label class="admin-form-label">Tên đăng nhập (*):</label>
                            <input type="text" name="username" required class="admin-form-control" 
                                   value="${user != null ? user.username : ''}" ${user != null ? 'readonly style="opacity:0.6;"' : ''}>
                        </div>

                        <div class="admin-form-group">
                            <label class="admin-form-label">Mật khẩu ${user != null ? '(Để trống nếu không đổi)' : '(*)'}:</label>
                            <input type="password" name="password" ${user == null ? 'required' : ''} class="admin-form-control">
                        </div>
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">Họ và tên (*):</label>
                        <input type="text" name="fullName" required class="admin-form-control" value="${user != null ? user.fullName : ''}">
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                        <div class="admin-form-group">
                            <label class="admin-form-label">Email (*):</label>
                            <input type="email" name="email" required class="admin-form-control" value="${user != null ? user.email : ''}">
                        </div>

                        <div class="admin-form-group">
                            <label class="admin-form-label">Số điện thoại:</label>
                            <input type="tel" name="phone" class="admin-form-control" value="${user != null ? user.phone : ''}">
                        </div>
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">Địa chỉ:</label>
                        <input type="text" name="address" class="admin-form-control" value="${user != null ? user.address : ''}">
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                        <div class="admin-form-group">
                            <label class="admin-form-label">Phân quyền vai trò:</label>
                            <select name="role" class="admin-form-control">
                                <option value="USER" ${user != null && user.role == 'USER' ? 'selected' : ''}>Khách hàng (USER)</option>
                                <option value="ADMIN" ${user != null && user.role == 'ADMIN' ? 'selected' : ''}>Quản trị viên (ADMIN)</option>
                            </select>
                        </div>

                        <div class="admin-form-group">
                            <label class="admin-form-label">Trạng thái tài khoản:</label>
                            <select name="status" class="admin-form-control">
                                <option value="ACTIVE" ${user == null || user.status == 'ACTIVE' ? 'selected' : ''}>Hoạt động (ACTIVE)</option>
                                <option value="BLOCKED" ${user != null && user.status == 'BLOCKED' ? 'selected' : ''}>Khóa tài khoản (BLOCKED)</option>
                            </select>
                        </div>
                    </div>

                    <div style="display: flex; gap: 12px; margin-top: 24px;">
                        <button type="submit" class="btn-stitch-primary">
                            <span class="material-symbols-outlined">save</span>
                            <span>Lưu thông tin</span>
                        </button>
                        <a href="${pageContext.request.contextPath}/admin/users" class="btn-stitch-danger" style="text-decoration: none; padding: 10px 18px; border-radius: var(--radius-md);">
                            Hủy bỏ
                        </a>
                    </div>
                </form>
            </div>

        </div>

    </div>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="pageTitle" value="Quản Lý Tài Khoản Người Dùng" scope="request" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý người dùng - Admin CellphoneX</title>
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
                        <h2 class="chart-title">Danh Sách Tài Khoản</h2>
                        <span style="font-size: 13px; color: var(--stitch-text-muted);">Tổng cộng: ${users.size()} tài khoản trong hệ thống</span>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin/users?action=form" class="btn-stitch-primary">
                        <span class="material-symbols-outlined">person_add</span>
                        <span>Thêm người dùng mới</span>
                    </a>
                </div>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Người dùng</th>
                            <th>Liên hệ</th>
                            <th>Vai trò</th>
                            <th>Trạng thái</th>
                            <th>Ngày tạo</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="u" items="${users}">
                            <tr>
                                <td>#${u.id}</td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 10px;">
                                        <img src="${not empty u.avatar ? u.avatar : 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=150&q=80'}" 
                                             class="admin-avatar" alt="${u.username}">
                                        <div>
                                            <div style="font-weight: 600; color: #fff;">${u.fullName}</div>
                                            <div style="font-size: 11px; color: var(--stitch-text-muted);">@${u.username}</div>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div>${u.email}</div>
                                    <div style="font-size: 11px; color: var(--stitch-text-muted);">${not empty u.phone ? u.phone : 'Chưa cập nhật'}</div>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${u.role == 'ADMIN'}">
                                            <span class="badge badge-primary">ADMIN</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge" style="background: rgba(255,255,255,0.1); color: #e5e7eb;">USER</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${u.status == 'ACTIVE'}">
                                            <span class="badge badge-success">HOẠT ĐỘNG</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-danger">ĐÃ KHÓA</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <fmt:formatDate value="${u.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                </td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 8px;">
                                        <!-- Edit -->
                                        <a href="${pageContext.request.contextPath}/admin/users?action=form&id=${u.id}" 
                                           style="color: var(--stitch-primary); font-size: 12px; font-weight: 600;">Sửa</a>

                                        <!-- Toggle status -->
                                        <form action="${pageContext.request.contextPath}/admin/users" method="POST" style="margin: 0;">
                                            <input type="hidden" name="action" value="toggle_status">
                                            <input type="hidden" name="id" value="${u.id}">
                                            <button type="submit" style="background: none; border: none; color: ${u.status == 'ACTIVE' ? 'var(--stitch-warning)' : 'var(--stitch-success)'}; font-size: 12px; font-weight: 600; cursor: pointer;">
                                                ${u.status == 'ACTIVE' ? 'Khóa' : 'Mở khóa'}
                                            </button>
                                        </form>

                                        <!-- Delete -->
                                        <form action="${pageContext.request.contextPath}/admin/users" method="POST" style="margin: 0;">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="${u.id}">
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

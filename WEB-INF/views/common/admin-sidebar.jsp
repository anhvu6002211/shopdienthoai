<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<aside class="admin-sidebar">
    <div class="sidebar-brand">
        <span class="material-symbols-outlined" style="color: var(--neon-cyan); font-size: 26px;">terminal</span>
        <span>ORBITRON</span>
        <span class="brand-badge">HUD</span>
    </div>

    <nav class="sidebar-nav">
        <div class="nav-heading">Tổng quan</div>
        <a href="${pageContext.request.contextPath}/admin/dashboard" 
           class="sidebar-link ${pageContext.request.requestURI.endsWith('dashboard.jsp') || pageContext.request.servletPath.endsWith('/admin/dashboard') ? 'active' : ''}">
            <span class="material-symbols-outlined">analytics</span>
            <span>Báo cáo &amp; Biểu đồ</span>
        </a>

        <div class="nav-heading">Quản lý kho hàng</div>
        <a href="${pageContext.request.contextPath}/admin/products" 
           class="sidebar-link ${pageContext.request.servletPath.contains('/admin/products') ? 'active' : ''}">
            <span class="material-symbols-outlined">inventory_2</span>
            <span>Sản phẩm</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/categories" 
           class="sidebar-link ${pageContext.request.servletPath.contains('/admin/categories') ? 'active' : ''}">
            <span class="material-symbols-outlined">category</span>
            <span>Danh mục</span>
        </a>

        <div class="nav-heading">Bán hàng</div>
        <a href="${pageContext.request.contextPath}/admin/orders" 
           class="sidebar-link ${pageContext.request.servletPath.contains('/admin/orders') ? 'active' : ''}">
            <span class="material-symbols-outlined">receipt_long</span>
            <span>Đơn hàng</span>
        </a>

        <div class="nav-heading">Hệ thống</div>
        <a href="${pageContext.request.contextPath}/admin/users" 
           class="sidebar-link ${pageContext.request.servletPath.contains('/admin/users') ? 'active' : ''}">
            <span class="material-symbols-outlined">group</span>
            <span>Người dùng</span>
        </a>

        <div class="nav-heading">Khách hàng</div>
        <a href="${pageContext.request.contextPath}/home" target="_blank" class="sidebar-link">
            <span class="material-symbols-outlined">storefront</span>
            <span>Xem website</span>
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="sidebar-link" style="color: var(--stitch-danger); margin-top: auto;">
            <span class="material-symbols-outlined">logout</span>
            <span>Đăng xuất</span>
        </a>
    </nav>
</aside>

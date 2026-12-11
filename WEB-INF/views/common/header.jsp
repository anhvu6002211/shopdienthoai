<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<script>
    window.contextPath = '${pageContext.request.contextPath}';
</script>

<!-- Top announcement bar (Orbitron Cyber HUD Status) -->
<div class="top-banner">
    <span>▪▪ 001 // ORBITRON CYBER HUD</span>
    <span>STATUS: <strong style="color: var(--neon-green);">CALIBRATED &amp; ONLINE</strong></span>
    <span>// <strong>HOT DEAL CYBER MATRIX</strong>: GIẢM ĐẾN 2.000.000Đ KHI THANH TOÁN VIETQR</span>
</div>

<!-- Main sticky header -->
<header class="main-header">
    <div class="container header-container">
        
        <!-- Logo Orbitron HUD -->
        <a href="${pageContext.request.contextPath}/home" class="logo">
            <span class="material-symbols-outlined" style="font-size: 26px; color: var(--neon-cyan);">terminal</span>
            <span>ORBITRON<strong style="color: var(--neon-cyan);">X</strong></span>
            <span class="logo-badge">v2.1-HUD</span>
        </a>

        <!-- Catalog Toggle Button -->
        <a href="${pageContext.request.contextPath}/category" class="btn-category-toggle">
            <span class="material-symbols-outlined">menu</span>
            <span>Danh mục</span>
        </a>

        <!-- Smart Search Form with Live Suggestion -->
        <div class="search-wrapper">
            <form action="${pageContext.request.contextPath}/search" method="GET" class="search-form">
                <input type="text" name="keyword" class="search-input" 
                       placeholder="Bạn cần tìm điện thoại, laptop, phụ kiện gì?..." 
                       value="${param.keyword}" autocomplete="off" required>
                <button type="submit" class="search-btn" title="Tìm kiếm">
                    <span class="material-symbols-outlined">search</span>
                </button>
            </form>
            <div class="search-dropdown"></div>
        </div>

        <!-- Header Actions: Tra cứu, Giỏ hàng, Tài khoản -->
        <div class="header-actions">
            <!-- Tra cứu đơn hàng -->
            <a href="${pageContext.request.contextPath}/lookup-order" class="header-action-item">
                <span class="material-symbols-outlined">local_shipping</span>
                <span>Tra cứu đơn</span>
            </a>

            <!-- Giỏ hàng -->
            <a href="${pageContext.request.contextPath}/cart" class="header-action-item">
                <div class="header-action-icon-wrap">
                    <span class="material-symbols-outlined">shopping_cart</span>
                    <span class="cart-badge">${sessionScope.cart != null ? sessionScope.cart.totalQuantity : 0}</span>
                </div>
                <span>Giỏ hàng</span>
            </a>

            <!-- Tài khoản / Đăng nhập -->
            <div class="user-menu-wrap">
                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <div class="header-action-item" style="cursor: pointer;">
                            <span class="material-symbols-outlined">account_circle</span>
                            <span>${sessionScope.currentUser.fullName}</span>
                        </div>
                        <div class="user-dropdown">
                            <div class="user-dropdown-header">
                                <div class="user-dropdown-name">${sessionScope.currentUser.fullName}</div>
                                <div class="user-dropdown-role">
                                    <c:choose>
                                        <c:when test="${sessionScope.currentUser.admin}">Quản trị viên (Admin)</c:when>
                                        <c:otherwise>Thành viên Smember</c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            <c:if test="${sessionScope.currentUser.admin}">
                                <a href="${pageContext.request.contextPath}/admin/dashboard">
                                    <span class="material-symbols-outlined">dashboard</span>
                                    <span>Trang quản trị</span>
                                </a>
                            </c:if>
                            <a href="${pageContext.request.contextPath}/profile">
                                <span class="material-symbols-outlined">manage_accounts</span>
                                <span>Thông tin tài khoản</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/my-orders">
                                <span class="material-symbols-outlined">receipt_long</span>
                                <span>Đơn hàng của tôi</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/logout" style="color: var(--danger); border-top: 1px solid #f3f4f6;">
                                <span class="material-symbols-outlined">logout</span>
                                <span>Đăng xuất</span>
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login" class="header-action-item">
                            <span class="material-symbols-outlined">person</span>
                            <span>Đăng nhập</span>
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>

        </div>
    </div>
</header>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<header class="admin-topbar">
    <div class="admin-page-title">
        <c:out value="${pageTitle}" default="Hệ Thống Quản Trị" />
    </div>

    <div class="topbar-right">
        <div class="admin-user-profile">
            <img src="${sessionScope.currentUser != null && not empty sessionScope.currentUser.avatar ? sessionScope.currentUser.avatar : 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=150&q=80'}" 
                 alt="Admin Avatar" class="admin-avatar">
            <span style="font-size: 13px; font-weight: 600;">${sessionScope.currentUser.fullName}</span>
            <span class="badge badge-primary" style="font-size: 10px;">${sessionScope.currentUser.role}</span>
        </div>
    </div>
</header>

<!-- Alert messages -->
<c:if test="${not empty sessionScope.adminSuccess}">
    <div style="margin: 20px 32px 0; padding: 14px 20px; background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.3); border-radius: 12px; color: #34d399; font-size: 14px; font-weight: 500; display: flex; align-items: center; gap: 8px;">
        <span class="material-symbols-outlined">check_circle</span>
        <span>${sessionScope.adminSuccess}</span>
    </div>
    <c:remove var="adminSuccess" scope="session" />
</c:if>

<c:if test="${not empty sessionScope.adminError}">
    <div style="margin: 20px 32px 0; padding: 14px 20px; background: rgba(239, 68, 68, 0.15); border: 1px solid rgba(239, 68, 68, 0.3); border-radius: 12px; color: #f87171; font-size: 14px; font-weight: 500; display: flex; align-items: center; gap: 8px;">
        <span class="material-symbols-outlined">error</span>
        <span>${sessionScope.adminError}</span>
    </div>
    <c:remove var="adminError" scope="session" />
</c:if>

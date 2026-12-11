<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>

        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Đăng nhập Smember - CellphoneX</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        </head>

        <body>

            <!-- Header -->
            <jsp:include page="/WEB-INF/views/common/header.jsp" />

            <main class="container">

                <div
                    style="max-width: 440px; margin: 40px auto; background: var(--cyber-card); padding: 32px; border-radius: var(--radius-md); box-shadow: var(--card-glow); border: 1px solid var(--cyber-border);">

                    <div style="margin-bottom: 16px;">
                        <label
                            style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Tên
                            đăng nhập hoặc Email:</label>
                        <input type="text" name="username" required placeholder="admin hoặc tên đăng nhập"
                            value="${username}"
                            style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                    </div>

                    <div style="margin-bottom: 20px;">
                        <div style="display: flex; justify-content: space-between; margin-bottom: 6px;">
                            <label style="font-size: 13px; font-weight: 600; color: var(--text-main);">Mật khẩu:</label>
                            <a href="${pageContext.request.contextPath}/forgot-password"
                                style="font-size: 12px; color: var(--primary);">Quên mật khẩu?</a>
                        </div>

                        <c:if test="${not empty errorMessage}">
                            <div
                                style="background: #fef2f2; border: 1px solid #fecaca; border-radius: 8px; padding: 10px 14px; color: var(--danger); font-size: 13px; margin-bottom: 18px; display: flex; align-items: center; gap: 6px;">
                                <span class="material-symbols-outlined" style="font-size: 18px;">error</span>
                                <span>${errorMessage}</span>
                            </div>
                        </c:if>

                        <c:if test="${not empty sessionScope.authError}">
                            <div
                                style="background: #fffbeb; border: 1px solid #fde68a; border-radius: 8px; padding: 10px 14px; color: #b45309; font-size: 13px; margin-bottom: 18px; display: flex; align-items: center; gap: 6px;">
                                <span class="material-symbols-outlined" style="font-size: 18px;">warning</span>
                                <span>${sessionScope.authError}</span>
                            </div>
                            <c:remove var="authError" scope="session" />
                        </c:if>

                        <form action="${pageContext.request.contextPath}/login" method="POST">
                            <input type="hidden" name="redirect" value="${param.redirect}">

                            <div style="margin-bottom: 20px;">
                                <div style="display: flex; justify-content: space-between; margin-bottom: 6px;">
                                    <label style="font-size: 13px; font-weight: 600; color: var(--text-main);">Mật
                                        khẩu:</label>
                                    <a href="${pageContext.request.contextPath}/forgot-password"
                                        style="font-size: 12px; color: var(--primary);">Quên mật khẩu?</a>
                                </div>

                                <div style="margin-bottom: 20px;">
                                    <div style="display: flex; justify-content: space-between; margin-bottom: 6px;">
                                        <label style="font-size: 13px; font-weight: 600; color: var(--text-main);">Mật
                                            khẩu:</label>
                                        <a href="#" style="font-size: 12px; color: var(--primary);">Quên mật khẩu?</a>
                                    </div>
                                    <input type="password" name="password" required placeholder="Nhập mật khẩu của bạn"
                                        style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                                </div>

                                <button type="submit" class="btn-buy-now" style="width: 100%; margin-bottom: 16px;">
                                    ĐĂNG NHẬP
                                </button>

                                <div
                                    style="background: var(--cyber-surface); border: 1px solid var(--cyber-border-dim); border-radius: 8px; padding: 12px 14px; font-size: 12px; color: var(--text-muted); line-height: 1.6; margin-bottom: 16px;">
                                    💡 <em>Tài khoản thử nghiệm:</em><br>
                                    • Admin: <code style="color: var(--neon-cyan);">admin</code> / <code
                                        style="color: var(--neon-cyan);">admin123</code><br>
                                    • Khách hàng: <code style="color: var(--neon-cyan);">customer</code> / <code
                                        style="color: var(--neon-cyan);">123456</code>
                                </div>

                                <div style="text-align: center; font-size: 13px; color: var(--text-muted);">
                                    Bạn chưa có tài khoản?
                                    <a href="${pageContext.request.contextPath}/register"
                                        style="color: var(--primary); font-weight: 600;">Đăng ký ngay</a>
                                </div>
                        </form>

                    </div>

            </main>

            <!-- Footer -->
            <jsp:include page="/WEB-INF/views/common/footer.jsp" />

        </body>

        </html>
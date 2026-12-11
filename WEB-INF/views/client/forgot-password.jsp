<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quên mật khẩu - CellphoneX</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

    <jsp:include page="/WEB-INF/views/common/header.jsp" />

    <main class="container">
        <div style="max-width: 460px; margin: 40px auto; background: var(--cyber-card); padding: 32px; border-radius: var(--radius-md); box-shadow: var(--card-glow); border: 1px solid var(--cyber-border);">

            <div style="text-align: center; margin-bottom: 24px;">
                <h1 style="font-size: 22px; font-weight: 700; color: var(--text-main); margin-bottom: 6px;">KHÔI PHỤC MẬT KHẨU</h1>
                <p style="font-size: 13px; color: var(--text-muted);">Nhập tên đăng nhập hoặc email để đặt lại mật khẩu mới</p>
            </div>

            <c:if test="${not empty errorMessage}">
                <div style="background: rgba(255,0,85,0.12); border: 1px solid var(--neon-magenta); border-radius: 8px; padding: 10px 14px; color: #ff80ab; font-size: 13px; margin-bottom: 18px; display: flex; align-items: center; gap: 6px;">
                    <span class="material-symbols-outlined" style="font-size: 18px;">error</span>
                    <span>${errorMessage}</span>
                </div>
            </c:if>

            <c:if test="${not empty successMessage}">
                <div style="background: rgba(0,255,157,0.12); border: 1px solid var(--neon-green); border-radius: 8px; padding: 10px 14px; color: var(--neon-green); font-size: 13px; margin-bottom: 18px; display: flex; align-items: center; gap: 6px;">
                    <span class="material-symbols-outlined" style="font-size: 18px;">check_circle</span>
                    <span>${successMessage}</span>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/forgot-password" method="POST">
                <div style="margin-bottom: 16px;">
                    <label style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Tên đăng nhập hoặc Email:</label>
                    <input type="text" name="identifier" required placeholder="Nhập username hoặc email đã đăng ký" value="${identifier}"
                           style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                </div>

                <div style="margin-bottom: 16px;">
                    <label style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Mật khẩu mới:</label>
                    <input type="password" name="newPassword" required minlength="6" placeholder="Tối thiểu 6 ký tự"
                           style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                </div>

                <div style="margin-bottom: 22px;">
                    <label style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Xác nhận mật khẩu mới:</label>
                    <input type="password" name="confirmPassword" required minlength="6" placeholder="Nhập lại mật khẩu mới"
                           style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                </div>

                <button type="submit" class="btn-buy-now" style="width: 100%; margin-bottom: 16px;">
                    ĐẶT LẠI MẬT KHẨU
                </button>

                <div style="text-align: center; font-size: 13px; color: var(--text-muted);">
                    Đã nhớ mật khẩu?
                    <a href="${pageContext.request.contextPath}/login" style="color: var(--primary); font-weight: 600;">Quay lại đăng nhập</a>
                </div>
            </form>
        </div>
    </main>

    <jsp:include page="/WEB-INF/views/common/footer.jsp" />

</body>
</html>

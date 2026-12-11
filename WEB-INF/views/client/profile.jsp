<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hồ sơ cá nhân - CellphoneX</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

    <jsp:include page="/WEB-INF/views/common/header.jsp" />

    <main class="container">
        <div style="max-width: 640px; margin: 36px auto; background: var(--cyber-card); padding: 32px; border-radius: var(--radius-md); box-shadow: var(--card-glow); border: 1px solid var(--cyber-border);">

            <div style="display: flex; align-items: center; gap: 14px; margin-bottom: 24px; padding-bottom: 16px; border-bottom: 1px solid var(--cyber-border-dim);">
                <span class="material-symbols-outlined" style="font-size: 40px; color: var(--neon-cyan);">account_circle</span>
                <div>
                    <h1 style="font-size: 20px; font-weight: 700; color: var(--text-main); margin-bottom: 4px;">HỒ SƠ TÀI KHOẢN</h1>
                    <p style="font-size: 13px; color: var(--text-muted);">Tên đăng nhập: <strong style="color: var(--neon-cyan);">${sessionScope.currentUser.username}</strong></p>
                </div>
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

            <form action="${pageContext.request.contextPath}/profile" method="POST">
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 14px; margin-bottom: 14px;">
                    <div>
                        <label style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Họ và tên:</label>
                        <input type="text" name="fullName" required value="${sessionScope.currentUser.fullName}"
                               style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                    </div>
                    <div>
                        <label style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Số điện thoại:</label>
                        <input type="tel" name="phone" value="${sessionScope.currentUser.phone}"
                               style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                    </div>
                </div>

                <div style="margin-bottom: 14px;">
                    <label style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Email:</label>
                    <input type="email" name="email" required value="${sessionScope.currentUser.email}"
                           style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                </div>

                <div style="margin-bottom: 20px;">
                    <label style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Địa chỉ giao hàng mặc định:</label>
                    <input type="text" name="address" value="${sessionScope.currentUser.address}"
                           style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                </div>

                <div style="padding-top: 16px; border-top: 1px solid var(--cyber-border-dim); margin-bottom: 20px;">
                    <p style="font-size: 13px; color: var(--text-muted); margin-bottom: 12px;">Đổi mật khẩu (bỏ trống nếu không muốn thay đổi):</p>
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 14px;">
                        <div>
                            <label style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Mật khẩu mới:</label>
                            <input type="password" name="newPassword" placeholder="Tối thiểu 6 ký tự"
                                   style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                        </div>
                        <div>
                            <label style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Xác nhận mật khẩu:</label>
                            <input type="password" name="confirmPassword" placeholder="Nhập lại mật khẩu mới"
                                   style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                        </div>
                    </div>
                </div>

                <button type="submit" class="btn-buy-now" style="width: 100%;">
                    LƯU THAY ĐỔI
                </button>
            </form>
        </div>
    </main>

    <jsp:include page="/WEB-INF/views/common/footer.jsp" />

</body>
</html>

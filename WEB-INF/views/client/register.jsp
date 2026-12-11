<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>

        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Đăng ký tài khoản Smember - CellphoneX</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        </head>

        <body>

            <!-- Header -->
            <jsp:include page="/WEB-INF/views/common/header.jsp" />

            <main class="container">

                <div
                    style="max-width: 500px; margin: 36px auto; background: var(--cyber-card); padding: 32px; border-radius: var(--radius-md); box-shadow: var(--card-glow); border: 1px solid var(--cyber-border);">

                    <div style="text-align: center; margin-bottom: 24px;">
                        <h1 style="font-size: 22px; font-weight: 700; color: var(--text-main); margin-bottom: 6px;">ĐĂNG
                            KÝ THÀNH VIÊN</h1>
                        <p style="font-size: 13px; color: var(--text-muted);">Gia nhập Smember để nhận vô vàn ưu đãi và
                            voucher hấp dẫn</p>
                    </div>

                    <c:if test="${not empty errorMessage}">
                        <div
                            style="background: #fef2f2; border: 1px solid #fecaca; border-radius: 8px; padding: 10px 14px; color: var(--danger); font-size: 13px; margin-bottom: 18px; display: flex; align-items: center; gap: 6px;">
                            <span class="material-symbols-outlined" style="font-size: 18px;">error</span>
                            <span>${errorMessage}</span>
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/register" method="POST">

                        <div style="margin-bottom: 14px;">
                            <label
                                style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Họ
                                và tên (*):</label>
                            <input type="text" name="fullName" required placeholder="Nguyễn Văn A" value="${fullName}"
                                style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                        </div>

                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 14px; margin-bottom: 14px;">
                            <div>
                                <label
                                    style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Tên
                                    đăng nhập (*):</label>
                                <input type="text" name="username" required placeholder="nguyenvana" value="${username}"
                                    style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                            </div>
                            <div>
                                <label
                                    style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Số
                                    điện thoại:</label>
                                <input type="tel" name="phone" placeholder="0912345678" value="${phone}"
                                    style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                            </div>
                        </div>

                        <div style="margin-bottom: 14px;">
                            <label
                                style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Email
                                (*):</label>
                            <input type="email" name="email" required placeholder="vana@example.com" value="${email}"
                                style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                        </div>

                        <div style="margin-bottom: 14px;">
                            <label
                                style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Địa
                                chỉ:</label>
                            <input type="text" name="address" placeholder="Quận/Huyện, Tỉnh/TP" value="${address}"
                                style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                        </div>

                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 14px; margin-bottom: 20px;">
                            <div>
                                <label
                                    style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Mật
                                    khẩu (*):</label>
                                <input type="password" name="password" required placeholder="Tối thiểu 6 ký tự"
                                    style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                            </div>
                            <div>
                                <label
                                    style="font-size: 13px; font-weight: 600; color: var(--text-main); display: block; margin-bottom: 6px;">Xác
                                    nhận mật khẩu (*):</label>
                                <input type="password" name="confirmPassword" required placeholder="Nhập lại mật khẩu"
                                    style="width: 100%; padding: 10px 14px; background: var(--cyber-surface); color: var(--text-main); border: 1px solid var(--cyber-border); border-radius: var(--radius-sm); font-size: 14px; outline: none;">
                            </div>
                        </div>

                        <button type="submit" class="btn-buy-now" style="width: 100%; margin-bottom: 16px;">
                            ĐĂNG KÝ TÀI KHOẢN
                        </button>

                        <div style="text-align: center; font-size: 13px; color: var(--text-muted);">
                            Đã có tài khoản Smember?
                            <a href="${pageContext.request.contextPath}/login"
                                style="color: var(--primary); font-weight: 600;">Đăng nhập ngay</a>
                        </div>

                    </form>

                </div>

            </main>

            <!-- Footer -->
            <jsp:include page="/WEB-INF/views/common/footer.jsp" />

        </body>

        </html>
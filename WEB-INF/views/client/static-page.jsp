<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} - CellphoneX</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .static-content h3 { color: var(--neon-cyan); font-size: 16px; margin: 18px 0 8px; }
        .static-content p { color: var(--text-main); font-size: 14px; line-height: 1.75; margin-bottom: 10px; }
        .static-content code { color: var(--neon-green); background: var(--cyber-surface); padding: 2px 6px; border-radius: 4px; }
    </style>
</head>
<body>

    <jsp:include page="/WEB-INF/views/common/header.jsp" />

    <main class="container">
        <nav style="padding: 16px 0; font-size: 13px; color: var(--text-muted); display: flex; align-items: center; gap: 8px;">
            <a href="${pageContext.request.contextPath}/home" style="display: flex; align-items: center;">
                <span class="material-symbols-outlined" style="font-size: 18px;">home</span>
            </a>
            <span>/</span>
            <span style="color: var(--text-main); font-weight: 500;">${pageTitle}</span>
        </nav>

        <div style="background: var(--cyber-card); padding: 32px; border-radius: var(--radius-md); border: 1px solid var(--cyber-border); box-shadow: var(--card-glow); margin-bottom: 36px;">
            <div style="display: flex; align-items: center; gap: 12px; padding-bottom: 16px; margin-bottom: 16px; border-bottom: 1px solid var(--cyber-border-dim);">
                <span class="material-symbols-outlined" style="font-size: 32px; color: var(--neon-cyan);">${pageIcon}</span>
                <h1 style="font-size: 22px; font-weight: 700; color: var(--text-main); margin: 0;">${pageTitle}</h1>
            </div>

            <div class="static-content">
                ${pageContent}
            </div>

            <div style="margin-top: 24px; padding-top: 16px; border-top: 1px solid var(--cyber-border-dim);">
                <a href="${pageContext.request.contextPath}/home" style="color: var(--primary); font-size: 14px; font-weight: 600; display: inline-flex; align-items: center; gap: 6px;">
                    <span class="material-symbols-outlined" style="font-size: 18px;">arrow_back</span>
                    <span>Quay về trang chủ</span>
                </a>
            </div>
        </div>
    </main>

    <jsp:include page="/WEB-INF/views/common/footer.jsp" />

</body>
</html>

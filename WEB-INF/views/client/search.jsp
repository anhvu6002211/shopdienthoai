<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Tìm kiếm: "${keyword}" - CellphoneX</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
            </head>

            <body>

                <!-- Header -->
                <jsp:include page="/WEB-INF/views/common/header.jsp" />

                <main class="container">

                    <!-- Search Heading -->
                    <div style="padding: 24px 0 16px;">
                        <h1 style="font-size: 20px; font-weight: 700;">
                            Kết quả tìm kiếm cho: <span style="color: var(--primary);">"${keyword}"</span>
                            <span
                                style="font-size: 14px; font-weight: 400; color: var(--text-muted); margin-left: 8px;">(${totalProducts}
                                sản phẩm)</span>
                        </h1>
                    </div>

                    <div class="category-page-grid">

                        <!-- Left Filters -->
                        <aside class="filter-sidebar">
                            <h3
                                style="font-size: 16px; font-weight: 700; margin-bottom: 16px; display: flex; align-items: center; gap: 6px;">
                                <span class="material-symbols-outlined">filter_alt</span>
                                <span>LỌC KẾT QUẢ</span>
                            </h3>

                            <!-- Filter: Thương hiệu -->
                            <div class="filter-group">
                                <div class="filter-heading">Thương hiệu</div>
                                <div class="filter-chip-list">
                                    <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&price=${selectedPrice}&sort=${selectedSort}"
                                        class="filter-chip ${empty selectedBrand ? 'active' : ''}">Tất cả</a>
                                    <c:forEach var="b" items="${brands}">
                                        <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${b}&price=${selectedPrice}&sort=${selectedSort}"
                                            class="filter-chip ${selectedBrand == b ? 'active' : ''}">${b}</a>
                                    </c:forEach>
                                </div>
                            </div>

                            <!-- Filter: Mức giá -->
                            <div class="filter-group">
                                <div class="filter-heading">Mức giá</div>
                                <div class="filter-list">
                                    <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${selectedBrand}&sort=${selectedSort}"
                                        class="filter-chip ${empty selectedPrice ? 'active' : ''}">Tất cả mức giá</a>
                                    <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${selectedBrand}&price=under_5m&sort=${selectedSort}"
                                        class="filter-chip ${selectedPrice == 'under_5m' ? 'active' : ''}">Dưới 5
                                        triệu</a>
                                    <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${selectedBrand}&price=5m_10m&sort=${selectedSort}"
                                        class="filter-chip ${selectedPrice == '5m_10m' ? 'active' : ''}">Từ 5 - 10
                                        triệu</a>
                                    <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${selectedBrand}&price=10m_20m&sort=${selectedSort}"
                                        class="filter-chip ${selectedPrice == '10m_20m' ? 'active' : ''}">Từ 10 - 20
                                        triệu</a>
                                    <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${selectedBrand}&price=above_20m&sort=${selectedSort}"
                                        class="filter-chip ${selectedPrice == 'above_20m' ? 'active' : ''}">Trên 20
                                        triệu</a>
                                </div>
                            </div>
                        </aside>

                        <!-- Right Results -->
                        <div>
                            <!-- Sorting Bar -->
                            <div class="sort-bar">
                                <div style="font-size: 14px; font-weight: 500;">
                                    Hiển thị trang ${currentPage} / ${totalPages > 0 ? totalPages : 1}
                                </div>
                                <div class="sort-options">
                                    <span style="font-size: 13px; color: var(--text-muted);">Sắp xếp:</span>
                                    <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${selectedBrand}&price=${selectedPrice}&sort=popular"
                                        class="filter-chip ${selectedSort == 'popular' || empty selectedSort ? 'active' : ''}">Bán
                                        chạy</a>
                                    <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${selectedBrand}&price=${selectedPrice}&sort=price_asc"
                                        class="filter-chip ${selectedSort == 'price_asc' ? 'active' : ''}">Giá tăng
                                        dần</a>
                                    <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${selectedBrand}&price=${selectedPrice}&sort=price_desc"
                                        class="filter-chip ${selectedSort == 'price_desc' ? 'active' : ''}">Giá giảm
                                        dần</a>
                                </div>
                            </div>

                            <c:choose>
                                <c:when test="${not empty products}">
                                    <div class="product-grid" style="grid-template-columns: repeat(3, 1fr);">
                                        <c:forEach var="p" items="${products}">
                                            <div class="product-card">
                                                <div class="badge-group">
                                                    <c:if test="${p.discountPercent > 0}">
                                                        <span class="badge-discount">Giảm ${p.discountPercent}%</span>
                                                    </c:if>
                                                    <span class="badge-installment">Trả góp 0%</span>
                                                </div>

                                                <a href="${pageContext.request.contextPath}/product?id=${p.id}"
                                                    class="product-thumbnail-wrap">
                                                    <img src="${p.image}" alt="${p.name}" class="product-thumbnail"
                                                        loading="lazy">
                                                </a>

                                                <div>
                                                    <a href="${pageContext.request.contextPath}/product?id=${p.id}">
                                                        <h3 class="product-title">${p.name}</h3>
                                                    </a>
                                                    <div class="product-prices">
                                                        <span class="price-current">${p.formattedSalePrice}</span>
                                                        <c:if test="${p.discountPercent > 0}">
                                                            <span class="price-original">${p.formattedPrice}</span>
                                                        </c:if>
                                                    </div>
                                                </div>

                                                <div class="product-meta">
                                                    <div class="rating-stars">
                                                        <span class="material-symbols-outlined"
                                                            style="font-size: 16px;">star</span>
                                                        <span>4.9</span>
                                                    </div>
                                                    <button class="card-action-btn btn-ajax-add-cart" data-id="${p.id}"
                                                        title="Thêm vào giỏ hàng">
                                                        <span class="material-symbols-outlined">add_shopping_cart</span>
                                                    </button>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>

                                    <!-- Pagination -->
                                    <c:if test="${totalPages > 1}">
                                        <div class="pagination">
                                            <c:forEach begin="1" end="${totalPages}" var="i">
                                                <a href="${pageContext.request.contextPath}/search?keyword=${keyword}&brand=${selectedBrand}&price=${selectedPrice}&sort=${selectedSort}&page=${i}"
                                                    class="page-item ${currentPage == i ? 'active' : ''}">${i}</a>
                                            </c:forEach>
                                        </div>
                                    </c:if>

                                </c:when>
                                <c:otherwise>
                                    <div
                                        style="background: var(--cyber-card); padding: 60px 20px; text-align: center; border-radius: 12px; border: 1px solid var(--cyber-border);">
                                        <span class="material-symbols-outlined"
                                            style="font-size: 54px; color: var(--text-light); margin-bottom: 12px;">search_off</span>
                                        <h3 style="font-size: 18px; margin-bottom: 8px;">Không tìm thấy sản phẩm nào phù
                                            hợp với từ khóa "${keyword}"</h3>
                                        <p style="color: var(--text-muted); font-size: 14px;">Bạn có thể kiểm tra lại
                                            chính tả hoặc thử tìm kiếm với các từ khóa phổ biến như "iPhone", "MacBook",
                                            "Samsung".</p>
                                    </div>
                                </c:otherwise>
                            </c:choose>

                        </div>

                    </div>

                </main>

                <!-- Footer -->
                <jsp:include page="/WEB-INF/views/common/footer.jsp" />

            </body>

            </html>
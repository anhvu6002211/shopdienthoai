<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ORBITRON // HỆ THỐNG CÔNG NGHỆ CYBER HUD</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

    <!-- Header -->
    <jsp:include page="/WEB-INF/views/common/header.jsp" />

    <main class="container">
        <!-- 1. Hero Section (Mega Menu + Slider + Side Banners) -->
        <section class="hero-section">
            <div class="hero-grid">
                
                <!-- Mega Menu Danh mục -->
                <aside class="category-sidebar">
                    <c:forEach var="cat" items="${categories}">
                        <a href="${pageContext.request.contextPath}/category?id=${cat.id}" class="category-menu-item">
                            <div class="category-item-left">
                                <span class="material-symbols-outlined">${not empty cat.icon ? cat.icon : 'devices'}</span>
                                <span>${cat.name}</span>
                            </div>
                            <span class="material-symbols-outlined" style="font-size: 16px; color: var(--text-light);">chevron_right</span>
                        </a>
                    </c:forEach>
                </aside>

                <!-- Hero Slider -->
                <div class="hero-slider-wrap" id="heroCarousel">
                    <div class="hero-slides-track" style="position: relative; width: 100%; height: 380px;">
                        <a href="${pageContext.request.contextPath}/product?id=13" class="hero-slide-link" style="position: absolute; inset: 0; opacity: 1; transition: opacity 0.5s ease; display: block;">
                            <img src="${pageContext.request.contextPath}/assets/images/banners/slide-1.png" alt="iPhone 18 Pro Max" class="hero-slide">
                        </a>
                        <a href="${pageContext.request.contextPath}/product?id=19" class="hero-slide-link" style="position: absolute; inset: 0; opacity: 0; transition: opacity 0.5s ease; display: block; pointer-events: none;">
                            <img src="${pageContext.request.contextPath}/assets/images/banners/slide-2.png" alt="Galaxy Z8 Series" class="hero-slide">
                        </a>
                        <a href="${pageContext.request.contextPath}/product?id=20" class="hero-slide-link" style="position: absolute; inset: 0; opacity: 0; transition: opacity 0.5s ease; display: block; pointer-events: none;">
                            <img src="${pageContext.request.contextPath}/assets/images/banners/slide-3.png" alt="OPPO Find X10" class="hero-slide">
                        </a>
                        <a href="${pageContext.request.contextPath}/product?id=31" class="hero-slide-link" style="position: absolute; inset: 0; opacity: 0; transition: opacity 0.5s ease; display: block; pointer-events: none;">
                            <img src="${pageContext.request.contextPath}/assets/images/banners/slide-4.png" alt="Laptop Lenovo" class="hero-slide">
                        </a>
                        <a href="${pageContext.request.contextPath}/product?id=32" class="hero-slide-link" style="position: absolute; inset: 0; opacity: 0; transition: opacity 0.5s ease; display: block; pointer-events: none;">
                            <img src="${pageContext.request.contextPath}/assets/images/banners/slide-5.jpg" alt="HONOR Pad X9b Max" class="hero-slide">
                        </a>
                        <a href="${pageContext.request.contextPath}/product?id=34" class="hero-slide-link" style="position: absolute; inset: 0; opacity: 0; transition: opacity 0.5s ease; display: block; pointer-events: none;">
                            <img src="${pageContext.request.contextPath}/assets/images/banners/slide-6.jpg" alt="Tai nghe Open Ear Xiaomi" class="hero-slide">
                        </a>
                        <a href="${pageContext.request.contextPath}/product?id=35" class="hero-slide-link" style="position: absolute; inset: 0; opacity: 0; transition: opacity 0.5s ease; display: block; pointer-events: none;">
                            <img src="${pageContext.request.contextPath}/assets/images/banners/slide-7.png" alt="Tai nghe Sony" class="hero-slide">
                        </a>
                    </div>
                    <button type="button" id="heroPrev" aria-label="Banner trước" style="position: absolute; left: 10px; top: 50%; transform: translateY(-50%); z-index: 3; background: rgba(6,16,28,0.65); color: #00f0ff; border: 1px solid rgba(0,240,255,0.4); border-radius: 50%; width: 34px; height: 34px; cursor: pointer; display: flex; align-items: center; justify-content: center;">
                        <span class="material-symbols-outlined" style="font-size: 20px;">chevron_left</span>
                    </button>
                    <button type="button" id="heroNext" aria-label="Banner sau" style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); z-index: 3; background: rgba(6,16,28,0.65); color: #00f0ff; border: 1px solid rgba(0,240,255,0.4); border-radius: 50%; width: 34px; height: 34px; cursor: pointer; display: flex; align-items: center; justify-content: center;">
                        <span class="material-symbols-outlined" style="font-size: 20px;">chevron_right</span>
                    </button>
                    <div id="heroDots" style="position: absolute; bottom: 10px; left: 50%; transform: translateX(-50%); z-index: 3; display: flex; gap: 6px;"></div>
                </div>
                <script>
                    (function() {
                        const slides = document.querySelectorAll('#heroCarousel .hero-slide-link');
                        const dotsWrap = document.getElementById('heroDots');
                        if (!slides.length) return;
                        let current = 0;
                        function showSlide(idx) {
                            current = (idx + slides.length) % slides.length;
                            slides.forEach((s, i) => {
                                s.style.opacity = i === current ? '1' : '0';
                                s.style.pointerEvents = i === current ? 'auto' : 'none';
                            });
                            dotsWrap.querySelectorAll('button').forEach((d, i) => {
                                d.style.background = i === current ? '#00f0ff' : 'rgba(255,255,255,0.4)';
                                d.style.width = i === current ? '18px' : '8px';
                            });
                        }
                        slides.forEach((_, i) => {
                            const dot = document.createElement('button');
                            dot.type = 'button';
                            dot.style.cssText = 'height:8px;width:8px;border-radius:4px;border:none;cursor:pointer;transition:all 0.25s;padding:0;';
                            dot.addEventListener('click', () => showSlide(i));
                            dotsWrap.appendChild(dot);
                        });
                        document.getElementById('heroPrev').addEventListener('click', () => showSlide(current - 1));
                        document.getElementById('heroNext').addEventListener('click', () => showSlide(current + 1));
                        showSlide(0);
                        setInterval(() => showSlide(current + 1), 4000);
                    })();
                </script>

                <!-- Side Banners -->
                <div class="hero-side-banners">
                    <a href="${pageContext.request.contextPath}/category?id=1" class="side-banner-card">
                        <img src="${pageContext.request.contextPath}/assets/images/banners/side-1.png" alt="Ưu đãi Smartphone">
                    </a>
                    <a href="${pageContext.request.contextPath}/category?id=2" class="side-banner-card">
                        <img src="${pageContext.request.contextPath}/assets/images/banners/side-2.png" alt="Ưu đãi Laptop">
                    </a>
                    <a href="${pageContext.request.contextPath}/category?id=4" class="side-banner-card">
                        <img src="${pageContext.request.contextPath}/assets/images/banners/side-3.png" alt="Ưu đãi Phụ kiện">
                    </a>
                </div>

            </div>
        </section>

        <!-- 2. FLASH SALE GIẢM SỐC (Phong cách CellphoneS) -->
        <section class="flash-sale-section">
            <div class="flash-sale-header">
                <div class="flash-sale-title">
                    <span class="material-symbols-outlined" style="font-size: 28px; color: var(--neon-cyan);">bolt</span>
                    <span>// 01. HOT SALE GIÁ SỐC</span>
                </div>
                <div class="countdown-box" id="flashCountdown">
                    <span>Kết thúc sau:</span>
                    <span class="countdown-digit" id="countHours">08</span>
                    <span>:</span>
                    <span class="countdown-digit" id="countMins">35</span>
                    <span>:</span>
                    <span class="countdown-digit" id="countSecs">42</span>
                </div>
            </div>

            <div class="product-grid" style="grid-template-columns: repeat(3, 1fr);">
                <c:forEach var="p" items="${hotSaleProducts}">
                    <div class="product-card">
                        <div class="badge-group">
                            <c:if test="${p.discountPercent > 0}">
                                <span class="badge-discount">Giảm ${p.discountPercent}%</span>
                            </c:if>
                            <span class="badge-installment">Trả góp 0%</span>
                        </div>

                        <a href="${pageContext.request.contextPath}/product?id=${p.id}" class="product-thumbnail-wrap">
                            <img src="${p.image}" alt="${p.name}" class="product-thumbnail" loading="lazy">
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
                            <div class="product-promo-note">
                                <span class="material-symbols-outlined" style="font-size: 14px;">workspace_premium</span>
                                <span>Smember giảm thêm đến 1%</span>
                            </div>
                        </div>

                        <div class="product-meta">
                            <div class="rating-stars">
                                <span class="material-symbols-outlined" style="font-size: 16px;">star</span>
                                <span>4.9</span>
                            </div>
                            <button class="card-action-btn btn-ajax-add-cart" data-id="${p.id}" title="Thêm vào giỏ hàng">
                                <span class="material-symbols-outlined">add_shopping_cart</span>
                            </button>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>

        <!-- 3. SẢN PHẨM NỔI BẬT -->
        <section class="section-wrapper">
            <div class="section-head">
                <h2 class="section-title">// 02. SẢN PHẨM NỔI BẬT</h2>
                <a href="${pageContext.request.contextPath}/category" class="section-link">
                    <span>Xem tất cả</span>
                    <span class="material-symbols-outlined">arrow_forward</span>
                </a>
            </div>

            <div class="product-grid">
                <c:forEach var="p" items="${featuredProducts}">
                    <div class="product-card">
                        <div class="badge-group">
                            <c:if test="${p.discountPercent > 0}">
                                <span class="badge-discount">Giảm ${p.discountPercent}%</span>
                            </c:if>
                            <span class="badge-installment">Trả góp 0%</span>
                        </div>

                        <a href="${pageContext.request.contextPath}/product?id=${p.id}" class="product-thumbnail-wrap">
                            <img src="${p.image}" alt="${p.name}" class="product-thumbnail" loading="lazy">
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
                            <div class="product-promo-note">
                                <span class="material-symbols-outlined" style="font-size: 14px;">verified</span>
                                <span>Bảo hành chính hãng 12 tháng</span>
                            </div>
                        </div>

                        <div class="product-meta">
                            <div class="rating-stars">
                                <span class="material-symbols-outlined" style="font-size: 16px;">star</span>
                                <span>4.8</span>
                            </div>
                            <button class="card-action-btn btn-ajax-add-cart" data-id="${p.id}" title="Thêm vào giỏ hàng">
                                <span class="material-symbols-outlined">add_shopping_cart</span>
                            </button>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>

        <!-- 4. KHỐI ĐIỆN THOẠI NỔI BẬT -->
        <section class="section-wrapper">
            <div class="section-head">
                <h2 class="section-title">// 03. ĐIỆN THOẠI CÔNG NGHỆ</h2>
                <a href="${pageContext.request.contextPath}/category?id=1" class="section-link">
                    <span>Xem tất cả điện thoại</span>
                    <span class="material-symbols-outlined">arrow_forward</span>
                </a>
            </div>

            <div class="product-grid">
                <c:forEach var="p" items="${phoneProducts}">
                    <div class="product-card">
                        <div class="badge-group">
                            <c:if test="${p.discountPercent > 0}">
                                <span class="badge-discount">Giảm ${p.discountPercent}%</span>
                            </c:if>
                            <span class="badge-installment">Trả góp 0%</span>
                        </div>

                        <a href="${pageContext.request.contextPath}/product?id=${p.id}" class="product-thumbnail-wrap">
                            <img src="${p.image}" alt="${p.name}" class="product-thumbnail" loading="lazy">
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
                            <div class="product-promo-note">
                                <span class="material-symbols-outlined" style="font-size: 14px;">bolt</span>
                                <span>Giao hàng siêu tốc 2 giờ</span>
                            </div>
                        </div>

                        <div class="product-meta">
                            <div class="rating-stars">
                                <span class="material-symbols-outlined" style="font-size: 16px;">star</span>
                                <span>5.0</span>
                            </div>
                            <button class="card-action-btn btn-ajax-add-cart" data-id="${p.id}" title="Thêm vào giỏ hàng">
                                <span class="material-symbols-outlined">add_shopping_cart</span>
                            </button>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>

        <!-- 5. KHỐI LAPTOP & MÁY TÍNH -->
        <section class="section-wrapper">
            <div class="section-head">
                <h2 class="section-title">// 04. LAPTOP &amp; MÁY TÍNH XÁCH TAY</h2>
                <a href="${pageContext.request.contextPath}/category?id=2" class="section-link">
                    <span>Xem tất cả laptop</span>
                    <span class="material-symbols-outlined">arrow_forward</span>
                </a>
            </div>

            <div class="product-grid">
                <c:forEach var="p" items="${laptopProducts}">
                    <div class="product-card">
                        <div class="badge-group">
                            <c:if test="${p.discountPercent > 0}">
                                <span class="badge-discount">Giảm ${p.discountPercent}%</span>
                            </c:if>
                            <span class="badge-installment">Trả góp 0%</span>
                        </div>

                        <a href="${pageContext.request.contextPath}/product?id=${p.id}" class="product-thumbnail-wrap">
                            <img src="${p.image}" alt="${p.name}" class="product-thumbnail" loading="lazy">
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
                            <div class="product-promo-note">
                                <span class="material-symbols-outlined" style="font-size: 14px;">card_giftcard</span>
                                <span>Tặng kèm Balo &amp; Chuột Gaming</span>
                            </div>
                        </div>

                        <div class="product-meta">
                            <div class="rating-stars">
                                <span class="material-symbols-outlined" style="font-size: 16px;">star</span>
                                <span>4.9</span>
                            </div>
                            <button class="card-action-btn btn-ajax-add-cart" data-id="${p.id}" title="Thêm vào giỏ hàng">
                                <span class="material-symbols-outlined">add_shopping_cart</span>
                            </button>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>

    </main>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />

</body>
</html>

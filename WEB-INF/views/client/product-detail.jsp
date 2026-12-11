<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>${product.name} - CellphoneX Chính Hãng</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css?v=2">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/3d-viewer.css">
            </head>

            <body>

                <!-- Header -->
                <jsp:include page="/WEB-INF/views/common/header.jsp" />

                <main class="container">

                    <!-- Breadcrumbs -->
                    <nav
                        style="padding: 16px 0; font-size: 13px; color: var(--text-muted); display: flex; align-items: center; gap: 8px;">
                        <a href="${pageContext.request.contextPath}/home" style="display: flex; align-items: center;">
                            <span class="material-symbols-outlined" style="font-size: 18px;">home</span>
                        </a>
                        <span>/</span>
                        <a href="${pageContext.request.contextPath}/category?id=${category.id}">${category.name}</a>
                        <span>/</span>
                        <span style="color: var(--text-main); font-weight: 500;">${product.name}</span>
                    </nav>

                    <!-- Product Detail Main Layout -->
                    <div class="product-detail-grid">

                        <!-- Left: Gallery with 3D Viewer Tab -->
                        <div class="detail-gallery">

                            <!-- ===== TAB SWITCHER: Ảnh chụp / 3D 360° ===== -->
                            <c:if test="${not empty product.model3d}">
                                <div class="gallery-tab-switcher">
                                    <button type="button" class="gallery-tab active" id="tabPhotos"
                                        onclick="switchGalleryTab('photos')">
                                        <span class="material-symbols-outlined">photo_library</span>
                                        <span>Ảnh sản phẩm</span>
                                    </button>
                                    <button type="button" class="gallery-tab" id="tab3D"
                                        onclick="switchGalleryTab('3d')">
                                        <span class="material-symbols-outlined">3d_rotation</span>
                                        <span>Xem 3D 360°</span>
                                        <span class="badge-3d-glow">3D</span>
                                    </button>
                                </div>
                            </c:if>

                            <!-- Panel 1: Ảnh chụp sản phẩm (mặc định) -->
                            <div id="panelPhotos" class="gallery-panel active">
                                <div class="main-image-wrap">
                                    <img id="mainDetailImage" class="main-image" src="${product.image}" alt="${product.name}">
                                </div>
                                <div style="display: flex; gap: 10px; justify-content: center;">
                                    <div class="thumb-item active" data-full-img="${product.image}"
                                        style="width: 60px; height: 60px; border: 2px solid var(--primary); border-radius: 8px; overflow: hidden; cursor: pointer; padding: 2px;">
                                        <img src="${product.image}"
                                            style="width: 100%; height: 100%; object-fit: contain;">
                                    </div>
                                </div>
                            </div>

                            <!-- Panel 2: Trình xem 3D Sketchfab (chỉ hiển thị khi có model_3d) -->
                            <c:if test="${not empty product.model3d}">
                                <div id="panel3D" class="gallery-panel panel-3d-viewer">

                                    <!-- Huy hiệu HUD góc trên -->
                                    <div class="viewer-3d-hud-badge">
                                        <span class="material-symbols-outlined">view_in_ar</span>
                                        <span>INTERACTIVE 360° 3D MODEL</span>
                                    </div>

                                    <!-- Sketchfab Iframe Container -->
                                    <div class="sketchfab-embed-wrapper" id="sketchfabContainer">
                                        <!-- Iframe được load lazy khi user bấm tab 3D -->
                                        <div class="viewer-3d-placeholder" id="viewer3dPlaceholder">
                                            <div class="placeholder-3d-icon">
                                                <span class="material-symbols-outlined">3d_rotation</span>
                                            </div>
                                            <div class="placeholder-3d-text">Nhấn để tải mô hình 3D tương tác</div>
                                            <div class="placeholder-3d-subtext">Xoay 360° • Thu phóng • Quan sát chi
                                                tiết</div>
                                        </div>
                                    </div>

                                    <!-- Hướng dẫn tương tác -->
                                    <div class="viewer-3d-controls-guide">
                                        <div class="guide-item">
                                            <span class="material-symbols-outlined">mouse</span>
                                            <span>Kéo chuột để xoay</span>
                                        </div>
                                        <div class="guide-item">
                                            <span class="material-symbols-outlined">pinch_zoom_in</span>
                                            <span>Cuộn / Chụm để zoom</span>
                                        </div>
                                        <div class="guide-item">
                                            <span class="material-symbols-outlined">open_with</span>
                                            <span>Chuột phải để di chuyển</span>
                                        </div>
                                    </div>
                                </div>
                            </c:if>

                            <div
                                style="margin-top: 24px; padding-top: 16px; border-top: 1px solid var(--cyber-border-dim); font-size: 13px;">
                                <div
                                    style="display: flex; align-items: center; gap: 8px; margin-bottom: 8px; color: var(--neon-green); font-weight: 600;">
                                    <span class="material-symbols-outlined">verified</span>
                                    <span>Sản phẩm chính hãng 100% VN/A</span>
                                </div>
                                <div
                                    style="display: flex; align-items: center; gap: 8px; margin-bottom: 8px; color: var(--text-muted);">
                                    <span class="material-symbols-outlined">local_shipping</span>
                                    <span>Giao hàng miễn phí nội thành Hà Nội &amp; TP.HCM</span>
                                </div>
                                <div style="display: flex; align-items: center; gap: 8px; color: var(--text-muted);">
                                    <span class="material-symbols-outlined">restart_alt</span>
                                    <span>1 đổi 1 trong 30 ngày nếu có lỗi từ nhà sản xuất</span>
                                </div>
                            </div>
                        </div>

                        <!-- Middle: Product Buy Box & Options -->
                        <div class="detail-info">
                            <h1 class="detail-title">${product.name}</h1>

                            <div
                                style="display: flex; align-items: center; gap: 16px; margin-bottom: 16px; font-size: 13px;">
                                <div class="rating-stars">
                                    <span class="material-symbols-outlined" style="font-size: 16px;">star</span>
                                    <span>4.9 (128 đánh giá)</span>
                                </div>
                                <span style="color: var(--text-light);">|</span>
                                <span style="color: var(--text-muted);">Thương hiệu: <strong
                                        style="color: var(--primary);">${product.brand}</strong></span>
                                <span style="color: var(--text-light);">|</span>
                                <span
                                    style="color: ${product.stock > 0 ? 'var(--success)' : 'var(--danger)'}; font-weight: 600;">
                                    ${product.stock > 0 ? 'Còn hàng (' += product.stock += ')' : 'Tạm hết hàng'}
                                </span>
                            </div>

                            <!-- Price Box -->
                            <div class="detail-price-box" id="detailPriceBox"
                                 data-base-sale="${product.salePrice != null ? product.salePrice.longValue() : product.price.longValue()}"
                                 data-base-orig="${product.price != null ? product.price.longValue() : 0}">
                                <span class="detail-sale-price" id="detailSalePrice">${product.formattedSalePrice}</span>
                                <c:if test="${product.discountPercent > 0}">
                                    <span class="detail-original-price" id="detailOrigPrice">${product.formattedPrice}</span>
                                    <span class="badge-discount">-${product.discountPercent}%</span>
                                </c:if>
                            </div>

                            <!-- Color selector -->
                            <c:if test="${not empty colorOptions}">
                                <div class="option-group">
                                    <div class="option-label">Chọn phiên bản màu sắc:</div>
                                    <div class="option-chips">
                                        <c:forEach var="col" items="${colorOptions}" varStatus="st">
                                            <button type="button" class="chip-btn ${st.first ? 'active' : ''}" onclick="selectOptionChip(this, false)">${col}</button>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:if>

                            <!-- Storage / Spec selector -->
                            <c:if test="${not empty storageOptions && not empty storageLabel}">
                                <div class="option-group">
                                    <div class="option-label">${storageLabel}</div>
                                    <div class="option-chips">
                                        <c:forEach var="opt" items="${storageOptions}">
                                            <button type="button" class="chip-btn ${opt[2]}" data-delta="${opt[1]}" onclick="selectOptionChip(this, true)">${opt[0]}</button>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:if>
                            <script>
                                function formatVnd(num) {
                                    return Math.max(0, Math.round(num)).toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.') + '₫';
                                }
                                function selectOptionChip(btn, updatePrice) {
                                    const group = btn.closest('.option-chips');
                                    if (!group) return;
                                    group.querySelectorAll('.chip-btn').forEach(b => b.classList.remove('active'));
                                    btn.classList.add('active');

                                    if (updatePrice) {
                                        const box = document.getElementById('detailPriceBox');
                                        if (!box) return;
                                        const baseSale = parseFloat(box.getAttribute('data-base-sale')) || 0;
                                        const baseOrig = parseFloat(box.getAttribute('data-base-orig')) || 0;
                                        const delta = parseFloat(btn.getAttribute('data-delta')) || 0;

                                        const saleEl = document.getElementById('detailSalePrice');
                                        const origEl = document.getElementById('detailOrigPrice');
                                        if (saleEl) saleEl.textContent = formatVnd(baseSale + delta);
                                        if (origEl && baseOrig > 0) origEl.textContent = formatVnd(baseOrig + delta);
                                    }
                                }
                            </script>

                            <!-- Promotions Box (CellphoneS style) -->
                            <div
                                style="background: var(--cyber-surface); border: 1px dashed var(--primary); border-radius: 12px; padding: 16px; margin: 20px 0;">
                                <div
                                    style="font-size: 14px; font-weight: 700; color: var(--primary); display: flex; align-items: center; gap: 6px; margin-bottom: 10px;">
                                    <span class="material-symbols-outlined">featured_seasonal_and_gifts</span>
                                    <span>KHUYẾN MÃI ĐẶC QUYỀN CELLPHONEX</span>
                                </div>
                                <ul
                                    style="font-size: 13px; line-height: 1.6; color: var(--text-main); list-style: disc; padding-left: 20px;">
                                    <li>Tặng củ sạc nhanh 25W hoặc giảm 200.000đ khi mua kèm phụ kiện.</li>
                                    <li>Trợ giá lên đời đến <strong>2.000.000đ</strong> khi thu cũ đổi mới.</li>
                                    <li>Giảm thêm 5% tối đa 500.000đ qua ví thanh toán VietQR / ShopeePay.</li>
                                    <li>Đặc quyền Smember: Tích lũy điểm đến 1% giá trị đơn hàng.</li>
                                </ul>
                            </div>

                            <!-- Buy Action Form -->
                            <form action="${pageContext.request.contextPath}/checkout" method="GET">
                                <input type="hidden" name="productId" value="${product.id}">
                                <div style="display: flex; align-items: center; gap: 14px; margin-bottom: 16px;">
                                    <span style="font-size: 13px; font-weight: 600;">Số lượng:</span>
                                    <div class="qty-control">
                                        <button type="button" class="qty-btn btn-qty-minus">-</button>
                                        <input type="number" id="productQuantity" name="quantity" value="1" min="1"
                                            max="${product.stock}" class="qty-input">
                                        <button type="button" class="qty-btn btn-qty-plus">+</button>
                                    </div>
                                </div>

                                <div class="buy-actions">
                                    <a href="${pageContext.request.contextPath}/cart"
                                        onclick="event.preventDefault(); document.querySelector('.btn-detail-add-cart').click(); setTimeout(() => window.location.href='${pageContext.request.contextPath}/checkout', 400);"
                                        class="btn-buy-now">
                                        MUA NGAY (Giao nhanh 2 giờ hoặc nhận tại shop)
                                    </a>
                                    <button type="button" class="btn-add-cart btn-detail-add-cart btn-ajax-add-cart"
                                        data-id="${product.id}">
                                        <span class="material-symbols-outlined">add_shopping_cart</span>
                                        <span>THÊM VÀO GIỎ HÀNG</span>
                                    </button>
                                </div>
                            </form>

                        </div>

                        <!-- Right: Technical Specs Table -->
                        <div class="detail-specs-sidebar">
                            <h3 class="specs-title">Thông số kỹ thuật</h3>
                            <table class="specs-table">
                                <c:forEach var="spec" items="${specsList}">
                                    <tr>
                                        <td>${spec[0]}</td>
                                        <td>${spec[1]}</td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty specsList}">
                                    <tr>
                                        <td>Thương hiệu</td>
                                        <td>${product.brand}</td>
                                    </tr>
                                    <tr>
                                        <td>Bảo hành</td>
                                        <td>12 tháng chính hãng</td>
                                    </tr>
                                </c:if>
                            </table>
                        </div>

                    </div>

                    <!-- Description Article -->
                    <section class="section-wrapper"
                        style="background: var(--cyber-card); padding: 28px; border-radius: var(--radius-md); border: 1px solid var(--cyber-border); margin-top: 32px;">
                        <h2 class="section-title" style="margin-bottom: 16px;">Đặc điểm nổi bật của ${product.name}</h2>
                        <div style="font-size: 15px; line-height: 1.8; color: #374151;">
                            <p style="margin-bottom: 14px;"><strong>${product.shortDesc}</strong></p>
                            <p>${product.description}</p>
                        </div>
                    </section>

                    <!-- Related Products -->
                    <c:if test="${not empty relatedProducts}">
                        <section class="section-wrapper">
                            <div class="section-head">
                                <h2 class="section-title">SẢN PHẨM TƯƠNG TỰ BẠN CÓ THỂ THÍCH</h2>
                            </div>
                            <div class="product-grid">
                                <c:forEach var="rp" items="${relatedProducts}">
                                    <div class="product-card">
                                        <div class="badge-group">
                                            <c:if test="${rp.discountPercent > 0}">
                                                <span class="badge-discount">Giảm ${rp.discountPercent}%</span>
                                            </c:if>
                                            <span class="badge-installment">Trả góp 0%</span>
                                        </div>
                                        <a href="${pageContext.request.contextPath}/product?id=${rp.id}"
                                            class="product-thumbnail-wrap">
                                            <img src="${rp.image}" alt="${rp.name}" class="product-thumbnail"
                                                loading="lazy">
                                        </a>
                                        <div>
                                            <a href="${pageContext.request.contextPath}/product?id=${rp.id}">
                                                <h3 class="product-title">${rp.name}</h3>
                                            </a>
                                            <div class="product-prices">
                                                <span class="price-current">${rp.formattedSalePrice}</span>
                                                <c:if test="${rp.discountPercent > 0}">
                                                    <span class="price-original">${rp.formattedPrice}</span>
                                                </c:if>
                                            </div>
                                        </div>
                                        <div class="product-meta">
                                            <div class="rating-stars">
                                                <span class="material-symbols-outlined"
                                                    style="font-size: 16px;">star</span>
                                                <span>4.9</span>
                                            </div>
                                            <button class="card-action-btn btn-ajax-add-cart" data-id="${rp.id}"
                                                title="Thêm vào giỏ hàng">
                                                <span class="material-symbols-outlined">add_shopping_cart</span>
                                            </button>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </section>
                    </c:if>

                </main>

                <!-- Footer -->
                <jsp:include page="/WEB-INF/views/common/footer.jsp" />

                <!-- ===== GIAI ĐOẠN 3: JavaScript điều khiển Tab 3D Viewer ===== -->
                <c:if test="${not empty product.model3d}">
                    <script>
                        // Biến lưu trạng thái đã load iframe hay chưa
                        let sketchfabLoaded = false;
                        const model3dValue = '${product.model3d}';

                        /**
                         * Chuyển đổi tab Gallery: 'photos' hoặc '3d'
                         */
                        function switchGalleryTab(tab) {
                            const panelPhotos = document.getElementById('panelPhotos');
                            const panel3D = document.getElementById('panel3D');
                            const tabPhotos = document.getElementById('tabPhotos');
                            const tab3D = document.getElementById('tab3D');

                            if (tab === '3d') {
                                // Ẩn panel ảnh, hiện panel 3D
                                panelPhotos.classList.remove('active');
                                panel3D.classList.add('active');
                                tabPhotos.classList.remove('active');
                                tab3D.classList.add('active');

                                // Lazy-load iframe lần đầu tiên
                                if (!sketchfabLoaded) {
                                    loadSketchfabViewer();
                                }
                            } else {
                                // Hiện panel ảnh, ẩn panel 3D
                                panelPhotos.classList.add('active');
                                panel3D.classList.remove('active');
                                tabPhotos.classList.add('active');
                                tab3D.classList.remove('active');
                            }
                        }

                        /**
                         * Tải mô hình 3D Sketchfab vào iframe.
                         * Hỗ trợ cả Sketchfab Model ID lẫn Full Embed URL.
                         */
                        function loadSketchfabViewer() {
                            const container = document.getElementById('sketchfabContainer');
                            const placeholder = document.getElementById('viewer3dPlaceholder');

                            let embedUrl = '';

                            // Phát hiện xem model3dValue là ID thuần hay URL đầy đủ
                            if (model3dValue.startsWith('http')) {
                                // Full URL (có thể là URL embed hoặc URL trang model)
                                if (model3dValue.includes('/embed')) {
                                    embedUrl = model3dValue;
                                } else {
                                    // Chuyển đổi URL trang sang URL embed
                                    embedUrl = model3dValue.replace('/3d-models/', '/models/').split('?')[0];
                                    if (!embedUrl.endsWith('/embed')) {
                                        embedUrl += '/embed';
                                    }
                                    embedUrl += '?autostart=1&camera=0&preload=1&transparent=0&ui_theme=dark';
                                }
                            } else {
                                // Chỉ có Model ID → tạo URL embed chuẩn
                                embedUrl = 'https://sketchfab.com/models/' + model3dValue + '/embed?autostart=1&camera=0&preload=1&transparent=0&ui_theme=dark';
                            }

                            // Tạo iframe
                            const iframe = document.createElement('iframe');
                            iframe.title = '${product.name} - Mô hình 3D 360°';
                            iframe.src = embedUrl;
                            iframe.frameBorder = '0';
                            iframe.allowFullscreen = true;
                            iframe.allow = 'autoplay; fullscreen; xr-spatial-tracking';
                            iframe.style.width = '100%';
                            iframe.style.height = '100%';
                            iframe.style.borderRadius = '8px';

                            // Hiệu ứng fade-in khi load xong
                            iframe.style.opacity = '0';
                            iframe.style.transition = 'opacity 0.6s ease';
                            iframe.onload = function () {
                                iframe.style.opacity = '1';
                                // Thêm hiệu ứng glow khi load thành công
                                container.classList.add('viewer-loaded');
                            };

                            // Xóa placeholder, chèn iframe
                            if (placeholder) placeholder.remove();
                            container.appendChild(iframe);
                            sketchfabLoaded = true;
                        }

                        // Click vào placeholder cũng load 3D viewer
                        document.addEventListener('DOMContentLoaded', function () {
                            const placeholder = document.getElementById('viewer3dPlaceholder');
                            if (placeholder) {
                                placeholder.addEventListener('click', function () {
                                    switchGalleryTab('3d');
                                });
                            }
                        });
                    </script>
                </c:if>

            </body>

            </html>
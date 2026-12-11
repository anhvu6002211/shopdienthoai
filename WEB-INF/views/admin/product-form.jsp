<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageTitle" value="${product != null ? 'Chỉnh Sửa Sản Phẩm' : 'Thêm Sản Phẩm Mới'}" scope="request" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} - Admin CellphoneX</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body class="admin-body">

    <!-- Sidebar -->
    <jsp:include page="/WEB-INF/views/common/admin-sidebar.jsp" />

    <div class="admin-main">
        
        <!-- Header -->
        <jsp:include page="/WEB-INF/views/common/admin-header.jsp" />

        <div class="admin-content-wrap">
            
            <div class="data-card" style="max-width: 800px; margin: 0 auto;">
                <div class="data-card-header">
                    <h2 class="chart-title">${pageTitle}</h2>
                    <a href="${pageContext.request.contextPath}/admin/products" style="color: var(--stitch-text-muted); font-size: 13px;">
                        ← Quay lại danh sách
                    </a>
                </div>

                <form action="${pageContext.request.contextPath}/admin/products" method="POST">
                    <input type="hidden" name="action" value="save">
                    <input type="hidden" name="id" value="${product != null ? product.id : ''}">

                    <div class="admin-form-group">
                        <label class="admin-form-label">Tên sản phẩm (*):</label>
                        <input type="text" name="name" required class="admin-form-control" 
                               placeholder="Ví dụ: iPhone 16 Pro Max 256GB Chính hãng VN/A" value="${product != null ? product.name : ''}">
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                        <div class="admin-form-group">
                            <label class="admin-form-label">Danh mục (*):</label>
                            <select name="categoryId" required class="admin-form-control">
                                <c:forEach var="c" items="${categories}">
                                    <option value="${c.id}" ${product != null && product.categoryId == c.id ? 'selected' : ''}>
                                        ${c.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="admin-form-group">
                            <label class="admin-form-label">Thương hiệu / Hãng (*):</label>
                            <input type="text" name="brand" required class="admin-form-control" 
                                   placeholder="Apple, Samsung, ASUS, Xiaomi..." value="${product != null ? product.brand : ''}">
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 16px;">
                        <div class="admin-form-group">
                            <label class="admin-form-label">Giá niêm yết (Giá gốc) (*):</label>
                            <input type="number" name="price" required min="0" step="1000" class="admin-form-control" 
                                   placeholder="34990000" value="${product != null ? product.price : ''}">
                        </div>

                        <div class="admin-form-group">
                            <label class="admin-form-label">Giá bán thực tế (Sale) (*):</label>
                            <input type="number" name="salePrice" required min="0" step="1000" class="admin-form-control" 
                                   placeholder="31990000" value="${product != null ? product.salePrice : ''}">
                        </div>

                        <div class="admin-form-group">
                            <label class="admin-form-label">Số lượng trong kho (*):</label>
                            <input type="number" name="stock" required min="0" class="admin-form-control" 
                                   placeholder="50" value="${product != null ? product.stock : 10}">
                        </div>
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">Đường dẫn thân thiện (Slug):</label>
                        <input type="text" name="slug" class="admin-form-control" 
                               placeholder="iphone-16-pro-max-256gb (Để trống để tự sinh)" value="${product != null ? product.slug : ''}">
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">URL Ảnh đại diện chính (*):</label>
                        <input type="url" name="image" required class="admin-form-control" 
                               placeholder="https://images.unsplash.com/..." value="${product != null ? product.image : ''}">
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">Mô tả ngắn (Hiển thị đầu trang):</label>
                        <textarea name="shortDesc" rows="2" class="admin-form-control" 
                                  placeholder="Màn hình Super Retina XDR 6.9 inch, chip A18 Pro 3nm...">${product != null ? product.shortDesc : ''}</textarea>
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">Thông số kỹ thuật (Ngăn cách bằng dấu |):</label>
                        <textarea name="specs" rows="3" class="admin-form-control" 
                                  placeholder="Màn hình: 6.9 inch OLED|Chip: Apple A18 Pro|RAM: 8GB|Bộ nhớ: 256GB|Pin: 4685 mAh">${product != null ? product.specs : ''}</textarea>
                    </div>

                    <div class="admin-form-group">
                        <label class="admin-form-label">Bài viết chi tiết sản phẩm:</label>
                        <textarea name="description" rows="5" class="admin-form-control" 
                                  placeholder="Nội dung đánh giá, trải nghiệm chi tiết về sản phẩm...">${product != null ? product.description : ''}</textarea>
                    </div>

                    <!-- ================================================================
                         GIAI ĐOẠN 4: PANEL QUẢN LÝ MÔ HÌNH 3D SKETCHFAB
                         Cyberpunk HUD Admin Command Center
                         ================================================================ -->
                    <div class="model3d-admin-panel" id="model3dPanel">
                        
                        <!-- Panel Header -->
                        <div class="model3d-panel-header">
                            <div class="model3d-panel-title">
                                <span class="material-symbols-outlined" style="font-size: 22px;">view_in_ar</span>
                                <span>MÔ HÌNH 3D TƯƠNG TÁC — SKETCHFAB</span>
                            </div>
                            <div class="model3d-panel-badge" id="model3dStatus">
                                <span class="status-dot"></span>
                                <span class="status-text">Chưa thiết lập</span>
                            </div>
                        </div>

                        <!-- Panel Body -->
                        <div class="model3d-panel-body">
                            
                            <!-- Input Row -->
                            <div class="model3d-input-row">
                                <div class="model3d-input-wrap">
                                    <label class="model3d-input-label">
                                        <span class="material-symbols-outlined" style="font-size: 16px;">link</span>
                                        Model ID hoặc Embed URL
                                    </label>
                                    <div class="model3d-input-field">
                                        <input type="text" name="model3d" class="model3d-input" 
                                               id="model3dInput"
                                               placeholder="b8e0ddc69a7c4f4a8647cce303ffad3b" 
                                               value="${product != null ? product.model3d : ''}"
                                               autocomplete="off"
                                               spellcheck="false">
                                        <button type="button" class="model3d-btn-clear" id="btnClearModel3d" 
                                                onclick="clearModel3d()" title="Xóa mô hình 3D">
                                            <span class="material-symbols-outlined">close</span>
                                        </button>
                                    </div>
                                    <div class="model3d-input-hint">
                                        <span class="material-symbols-outlined" style="font-size: 14px;">info</span>
                                        Dán Sketchfab Model ID (32 ký tự hex) hoặc URL nhúng đầy đủ. Để trống = không hiển thị 3D.
                                    </div>
                                </div>
                            </div>

                            <!-- Quick Select: Thư viện mẫu Sketchfab -->
                            <div class="model3d-quick-select">
                                <div class="model3d-quick-label">
                                    <span class="material-symbols-outlined" style="font-size: 16px;">apps</span>
                                    Chọn nhanh từ thư viện mẫu:
                                </div>
                                <div class="model3d-quick-chips">
                                    <button type="button" class="model3d-chip" onclick="setModel3d('b8e0ddc69a7c4f4a8647cce303ffad3b')" title="iPhone 16 Pro Max">
                                        📱 iPhone 16 Pro
                                    </button>
                                    <button type="button" class="model3d-chip" onclick="setModel3d('28a9561ee6a147e4b95ddde0a85aa2d5')" title="iPhone 14 Pro Max">
                                        📱 iPhone 14 Pro
                                    </button>
                                    <button type="button" class="model3d-chip" onclick="setModel3d('9c1488c03c584488b39414e25a2df463')" title="Samsung Galaxy S24 Ultra">
                                        📱 Galaxy S24
                                    </button>
                                    <button type="button" class="model3d-chip" onclick="setModel3d('d1dfd9a5b3a44d2d854cebb3d944c688')" title="Galaxy Z Fold">
                                        📱 Z Fold
                                    </button>
                                    <button type="button" class="model3d-chip" onclick="setModel3d('2be2792622744365b267ca08eec93145')" title="MacBook Pro">
                                        💻 MacBook Pro
                                    </button>
                                    <button type="button" class="model3d-chip" onclick="setModel3d('f52e50529d8a43f888f4b010636cf408')" title="iPad Pro M4">
                                        📟 iPad Pro
                                    </button>
                                    <button type="button" class="model3d-chip" onclick="setModel3d('a1e1fc08c4bc47d3989c7201b1eb3288')" title="AirPods Pro 2">
                                        🎧 AirPods Pro
                                    </button>
                                    <button type="button" class="model3d-chip" onclick="setModel3d('69661b181db84ea68b9dbf8b89417dc4')" title="Apple Watch Ultra 2">
                                        ⌚ Watch Ultra
                                    </button>
                                </div>
                            </div>

                            <!-- Live Preview -->
                            <div class="model3d-preview-section" id="model3dPreviewSection">
                                <div class="model3d-preview-header">
                                    <div class="model3d-preview-title">
                                        <span class="material-symbols-outlined" style="font-size: 18px;">3d_rotation</span>
                                        <span>XEM TRƯỚC TRỰC TIẾP</span>
                                    </div>
                                    <div class="model3d-preview-actions">
                                        <button type="button" class="model3d-action-btn" onclick="reloadPreview()" title="Tải lại">
                                            <span class="material-symbols-outlined">refresh</span>
                                        </button>
                                        <button type="button" class="model3d-action-btn" onclick="toggleFullscreenPreview()" title="Toàn màn hình">
                                            <span class="material-symbols-outlined">fullscreen</span>
                                        </button>
                                        <a id="sketchfabLink" href="#" target="_blank" class="model3d-action-btn" title="Mở trên Sketchfab">
                                            <span class="material-symbols-outlined">open_in_new</span>
                                        </a>
                                    </div>
                                </div>

                                <!-- Preview Container -->
                                <div class="model3d-preview-container" id="model3dPreviewContainer">
                                    <!-- Loading Skeleton -->
                                    <div class="model3d-preview-skeleton" id="previewSkeleton">
                                        <div class="skeleton-icon">
                                            <span class="material-symbols-outlined">hourglass_top</span>
                                        </div>
                                        <div class="skeleton-text">Đang tải mô hình 3D...</div>
                                    </div>
                                    <!-- Empty State -->
                                    <div class="model3d-preview-empty" id="previewEmpty">
                                        <span class="material-symbols-outlined" style="font-size: 48px; opacity: 0.3;">view_in_ar</span>
                                        <div style="margin-top: 8px; font-size: 12px; color: #475569;">Nhập Model ID để xem trước tại đây</div>
                                    </div>
                                    <!-- Iframe -->
                                    <iframe id="model3dPreviewIframe" 
                                            style="width: 100%; height: 100%; border: none; display: none;"
                                            allowfullscreen
                                            allow="autoplay; fullscreen; xr-spatial-tracking"></iframe>
                                </div>

                                <!-- Preview Footer Info -->
                                <div class="model3d-preview-footer" id="previewFooter" style="display: none;">
                                    <div class="preview-info-item">
                                        <span class="material-symbols-outlined" style="font-size: 14px;">fingerprint</span>
                                        <span>ID: <code id="previewModelId">—</code></span>
                                    </div>
                                    <div class="preview-info-item">
                                        <span class="material-symbols-outlined" style="font-size: 14px;">public</span>
                                        <span>Nguồn: Sketchfab.com</span>
                                    </div>
                                    <div class="preview-info-item preview-status-ok" id="previewStatusOk">
                                        <span class="material-symbols-outlined" style="font-size: 14px;">check_circle</span>
                                        <span>Đang hoạt động</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END: GIAI ĐOẠN 4 -->

                    <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 16px;">
                        <div class="admin-form-group">
                            <label class="admin-form-label">Sản phẩm nổi bật:</label>
                            <select name="isFeatured" class="admin-form-control">
                                <option value="0" ${product == null || product.isFeatured == 0 ? 'selected' : ''}>Bình thường</option>
                                <option value="1" ${product != null && product.isFeatured == 1 ? 'selected' : ''}>Nổi bật (Trang chủ)</option>
                            </select>
                        </div>

                        <div class="admin-form-group">
                            <label class="admin-form-label">Flash Sale giảm sốc:</label>
                            <select name="isHotSale" class="admin-form-control">
                                <option value="0" ${product == null || product.isHotSale == 0 ? 'selected' : ''}>Không</option>
                                <option value="1" ${product != null && product.isHotSale == 1 ? 'selected' : ''}>Hot Sale (Đếm ngược)</option>
                            </select>
                        </div>

                        <div class="admin-form-group">
                            <label class="admin-form-label">Trạng thái bán:</label>
                            <select name="status" class="admin-form-control">
                                <option value="1" ${product == null || product.status == 1 ? 'selected' : ''}>Đang kinh doanh</option>
                                <option value="0" ${product != null && product.status == 0 ? 'selected' : ''}>Ngừng kinh doanh</option>
                            </select>
                        </div>
                    </div>

                    <div style="display: flex; gap: 12px; margin-top: 24px;">
                        <button type="submit" class="btn-stitch-primary">
                            <span class="material-symbols-outlined">save</span>
                            <span>Lưu sản phẩm</span>
                        </button>
                        <a href="${pageContext.request.contextPath}/admin/products" class="btn-stitch-danger" style="text-decoration: none; padding: 10px 18px; border-radius: var(--radius-md);">
                            Hủy bỏ
                        </a>
                    </div>
                </form>
            </div>

        </div>

    </div>

    <!-- ================================================================
         GIAI ĐOẠN 4: JavaScript Quản Lý Mô Hình 3D (Admin)
         ================================================================ -->
    <script>
        let previewTimer = null;
        let currentModelId = '';
        const model3dInput = document.getElementById('model3dInput');

        /**
         * Khởi tạo: Theo dõi input và auto-preview nếu có giá trị sẵn
         */
        document.addEventListener('DOMContentLoaded', function() {
            // Lắng nghe sự kiện input
            model3dInput.addEventListener('input', function() {
                onModel3dInputChange(this.value);
            });

            // Auto-preview nếu đang chỉnh sửa sản phẩm có sẵn model_3d
            if (model3dInput.value.trim() !== '') {
                onModel3dInputChange(model3dInput.value);
            }
        });

        /**
         * Xử lý khi giá trị input thay đổi (debounce 600ms)
         */
        function onModel3dInputChange(value) {
            clearTimeout(previewTimer);
            value = value ? value.trim() : '';

            // Cập nhật trạng thái badge
            updateStatusBadge(value ? 'loading' : 'empty');

            if (!value) {
                showEmptyState();
                return;
            }

            previewTimer = setTimeout(function() {
                loadModel3dPreview(value);
            }, 600);
        }

        /**
         * Đặt Model ID từ Quick Select chips
         */
        function setModel3d(modelId) {
            model3dInput.value = modelId;
            onModel3dInputChange(modelId);

            // Highlight chip đang chọn
            document.querySelectorAll('.model3d-chip').forEach(chip => {
                chip.classList.remove('active');
                if (chip.getAttribute('onclick').includes(modelId)) {
                    chip.classList.add('active');
                }
            });
        }

        /**
         * Xóa trắng Model 3D
         */
        function clearModel3d() {
            model3dInput.value = '';
            showEmptyState();
            updateStatusBadge('empty');
            // Clear active chips
            document.querySelectorAll('.model3d-chip').forEach(c => c.classList.remove('active'));
        }

        /**
         * Chuyển đổi Model ID / URL → Embed URL chuẩn
         */
        function resolveEmbedUrl(value) {
            value = value.trim();
            if (value.startsWith('http')) {
                if (value.includes('/embed')) {
                    return value;
                }
                // Trích xuất model ID từ URL
                const match = value.match(/models\/([a-f0-9]{32})/i) || value.match(/([a-f0-9]{32})/i);
                if (match) {
                    return 'https://sketchfab.com/models/' + match[1] + '/embed?autostart=1&camera=0&preload=1&transparent=0&ui_theme=dark';
                }
                return value + (value.includes('?') ? '&' : '?') + 'autostart=1&camera=0&preload=1&transparent=0&ui_theme=dark';
            }
            // Pure Model ID
            return 'https://sketchfab.com/models/' + value + '/embed?autostart=1&camera=0&preload=1&transparent=0&ui_theme=dark';
        }

        /**
         * Trích xuất Model ID từ input value
         */
        function extractModelId(value) {
            value = value.trim();
            const match = value.match(/([a-f0-9]{32})/i);
            return match ? match[1] : value.substring(0, 32);
        }

        /**
         * Tải preview 3D
         */
        function loadModel3dPreview(value) {
            const iframe = document.getElementById('model3dPreviewIframe');
            const skeleton = document.getElementById('previewSkeleton');
            const empty = document.getElementById('previewEmpty');
            const footer = document.getElementById('previewFooter');
            const previewSection = document.getElementById('model3dPreviewSection');

            // Hiện skeleton loading
            skeleton.style.display = 'flex';
            empty.style.display = 'none';
            iframe.style.display = 'none';
            previewSection.style.display = 'block';

            const embedUrl = resolveEmbedUrl(value);
            currentModelId = extractModelId(value);

            // Cập nhật info
            document.getElementById('previewModelId').textContent = currentModelId;
            document.getElementById('sketchfabLink').href = 'https://sketchfab.com/3d-models/' + currentModelId;

            // Load iframe
            iframe.src = embedUrl;
            iframe.onload = function() {
                skeleton.style.display = 'none';
                iframe.style.display = 'block';
                footer.style.display = 'flex';
                updateStatusBadge('active');
            };
            iframe.onerror = function() {
                skeleton.style.display = 'none';
                iframe.style.display = 'none';
                updateStatusBadge('error');
            };
        }

        /**
         * Hiển thị trạng thái trống
         */
        function showEmptyState() {
            const iframe = document.getElementById('model3dPreviewIframe');
            const skeleton = document.getElementById('previewSkeleton');
            const empty = document.getElementById('previewEmpty');
            const footer = document.getElementById('previewFooter');

            iframe.src = '';
            iframe.style.display = 'none';
            skeleton.style.display = 'none';
            empty.style.display = 'flex';
            footer.style.display = 'none';
            currentModelId = '';
        }

        /**
         * Cập nhật badge trạng thái
         */
        function updateStatusBadge(state) {
            const badge = document.getElementById('model3dStatus');
            const dot = badge.querySelector('.status-dot');
            const text = badge.querySelector('.status-text');

            badge.className = 'model3d-panel-badge';

            switch(state) {
                case 'active':
                    badge.classList.add('status-active');
                    text.textContent = 'Đã kích hoạt';
                    break;
                case 'loading':
                    badge.classList.add('status-loading');
                    text.textContent = 'Đang tải...';
                    break;
                case 'error':
                    badge.classList.add('status-error');
                    text.textContent = 'Lỗi tải';
                    break;
                default:
                    badge.classList.add('status-empty');
                    text.textContent = 'Chưa thiết lập';
            }
        }

        /**
         * Tải lại preview
         */
        function reloadPreview() {
            if (model3dInput.value.trim()) {
                loadModel3dPreview(model3dInput.value);
            }
        }

        /**
         * Toggle fullscreen preview
         */
        function toggleFullscreenPreview() {
            const container = document.getElementById('model3dPreviewContainer');
            if (container.classList.contains('fullscreen-preview')) {
                container.classList.remove('fullscreen-preview');
                document.body.style.overflow = '';
            } else {
                container.classList.add('fullscreen-preview');
                document.body.style.overflow = 'hidden';
            }
        }

        // ESC để thoát fullscreen
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                const container = document.getElementById('model3dPreviewContainer');
                if (container && container.classList.contains('fullscreen-preview')) {
                    toggleFullscreenPreview();
                }
            }
        });
    </script>

</body>
</html>


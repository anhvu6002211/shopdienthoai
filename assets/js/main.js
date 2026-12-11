/**
 * CellphoneX Client Application JavaScript
 * Features: Live search auto-suggest, AJAX Cart, Flash Sale countdown, Toasts
 */

document.addEventListener('DOMContentLoaded', () => {

    // 1. Toast Notification Utility
    window.showToast = function(message, type = 'success') {
        let container = document.querySelector('.toast-container');
        if (!container) {
            container = document.createElement('div');
            container.className = 'toast-container';
            document.body.appendChild(container);
        }

        const toast = document.createElement('div');
        toast.className = `toast toast-${type}`;
        const icon = type === 'success' ? 'check_circle' : 'error';
        toast.innerHTML = `<span class="material-symbols-outlined">${icon}</span> <span>${message}</span>`;
        container.appendChild(toast);

        setTimeout(() => {
            toast.style.opacity = '0';
            toast.style.transform = 'translateX(100%)';
            toast.style.transition = 'all 0.3s ease';
            setTimeout(() => toast.remove(), 300);
        }, 3200);
    };

    // 2. AJAX Add to Cart
    document.querySelectorAll('.btn-ajax-add-cart').forEach(btn => {
        btn.addEventListener('click', (e) => {
            e.preventDefault();
            const productId = btn.getAttribute('data-id');
            const qtyInput = document.getElementById('productQuantity');
            const quantity = qtyInput ? qtyInput.value : 1;

            const contextPath = window.contextPath || '';
            const formData = new URLSearchParams();
            formData.append('action', 'add');
            formData.append('productId', productId);
            formData.append('quantity', quantity);
            formData.append('ajax', '1');

            fetch(`${contextPath}/cart`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                    'X-Requested-With': 'XMLHttpRequest'
                },
                body: formData.toString()
            })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    showToast(data.message || 'Đã thêm vào giỏ hàng thành công!', 'success');
                    // Cập nhật số lượng giỏ hàng trên header
                    const badge = document.querySelector('.cart-badge');
                    if (badge) {
                        badge.textContent = data.totalQuantity;
                    }
                } else {
                    showToast(data.message || 'Không thể thêm sản phẩm!', 'error');
                }
            })
            .catch(err => {
                console.error(err);
                showToast('Lỗi kết nối máy chủ!', 'error');
            });
        });
    });

    // 3. Live Search Auto-Suggestions
    const searchInput = document.querySelector('.search-input');
    const searchDropdown = document.querySelector('.search-dropdown');

    if (searchInput && searchDropdown) {
        let debounceTimer;

        searchInput.addEventListener('input', () => {
            const query = searchInput.value.trim();
            clearTimeout(debounceTimer);

            if (query.length < 2) {
                searchDropdown.innerHTML = '';
                searchDropdown.classList.remove('active');
                return;
            }

            debounceTimer = setTimeout(() => {
                const contextPath = window.contextPath || '';
                fetch(`${contextPath}/search?keyword=${encodeURIComponent(query)}&ajax=1`)
                    .then(res => res.json())
                    .then(products => {
                        searchDropdown.innerHTML = '';
                        if (products && products.length > 0) {
                            products.forEach(p => {
                                const item = document.createElement('a');
                                item.className = 'search-suggestion-item';
                                item.href = `${contextPath}/product?id=${p.id}`;
                                item.innerHTML = `
                                    <img src="${p.image}" alt="${p.name}">
                                    <div class="search-suggestion-info">
                                        <div class="search-suggestion-title">${p.name}</div>
                                        <div class="search-suggestion-price">${p.formattedSalePrice || (p.salePrice.toLocaleString('vi-VN') + '₫')}</div>
                                    </div>
                                `;
                                searchDropdown.appendChild(item);
                            });
                            searchDropdown.classList.add('active');
                        } else {
                            searchDropdown.innerHTML = '<div style="padding:12px; font-size:13px; color:#6b7280; text-align:center;">Không tìm thấy sản phẩm phù hợp</div>';
                            searchDropdown.classList.add('active');
                        }
                    })
                    .catch(console.error);
            }, 250);
        });

        // Click outside closes dropdown
        document.addEventListener('click', (e) => {
            if (!searchInput.contains(e.target) && !searchDropdown.contains(e.target)) {
                searchDropdown.classList.remove('active');
            }
        });
    }

    // 4. Flash Sale Countdown Timer (CellphoneS style)
    const countdownEl = document.getElementById('flashCountdown');
    if (countdownEl) {
        // Target: End of current day
        function updateCountdown() {
            const now = new Date();
            const end = new Date();
            end.setHours(23, 59, 59, 999);
            const diff = end - now;

            if (diff > 0) {
                const hours = String(Math.floor((diff / (1000 * 60 * 60)) % 24)).padStart(2, '0');
                const mins = String(Math.floor((diff / (1000 * 60)) % 60)).padStart(2, '0');
                const secs = String(Math.floor((diff / 1000) % 60)).padStart(2, '0');

                const hEl = document.getElementById('countHours');
                const mEl = document.getElementById('countMins');
                const sEl = document.getElementById('countSecs');
                if (hEl) hEl.textContent = hours;
                if (mEl) mEl.textContent = mins;
                if (sEl) sEl.textContent = secs;
            }
        }
        updateCountdown();
        setInterval(updateCountdown, 1000);
    }

    // 5. Product Detail Gallery Switcher
    const mainImg = document.getElementById('mainDetailImage');
    document.querySelectorAll('.thumb-item').forEach(thumb => {
        thumb.addEventListener('click', () => {
            document.querySelectorAll('.thumb-item').forEach(t => t.classList.remove('active'));
            thumb.classList.add('active');
            const targetSrc = thumb.getAttribute('data-full-img');
            if (mainImg && targetSrc) {
                mainImg.src = targetSrc;
            }
        });
    });

    // 6. Quantity Adjustment Buttons on Cart & Detail
    document.querySelectorAll('.btn-qty-minus').forEach(btn => {
        btn.addEventListener('click', () => {
            const input = btn.parentElement.querySelector('.qty-input');
            if (input) {
                let val = parseInt(input.value) || 1;
                if (val > 1) {
                    input.value = val - 1;
                    input.dispatchEvent(new Event('change'));
                }
            }
        });
    });

    document.querySelectorAll('.btn-qty-plus').forEach(btn => {
        btn.addEventListener('click', () => {
            const input = btn.parentElement.querySelector('.qty-input');
            if (input) {
                let val = parseInt(input.value) || 1;
                input.value = val + 1;
                input.dispatchEvent(new Event('change'));
            }
        });
    });
});

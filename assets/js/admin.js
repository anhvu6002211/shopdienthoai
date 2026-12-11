/**
 * CellphoneX Admin Dashboard JavaScript
 * High-tech charts with Chart.js, KPI visualizations, and table actions
 */

document.addEventListener('DOMContentLoaded', () => {

    // 1. Chart: Monthly Revenue
    const revenueCanvas = document.getElementById('monthlyRevenueChart');
    if (revenueCanvas && window.chartMonths && window.chartRevenues) {
        const ctx = revenueCanvas.getContext('2d');

        // Tạo gradient màu xanh Google Stitch
        const gradient = ctx.createLinearGradient(0, 0, 0, 280);
        gradient.addColorStop(0, 'rgba(66, 133, 244, 0.45)');
        gradient.addColorStop(1, 'rgba(66, 133, 244, 0.0)');

        new Chart(ctx, {
            type: 'line',
            data: {
                labels: window.chartMonths,
                datasets: [{
                    label: 'Doanh thu (VNĐ)',
                    data: window.chartRevenues,
                    borderColor: '#4285f4',
                    borderWidth: 3,
                    pointBackgroundColor: '#4285f4',
                    pointBorderColor: '#fff',
                    pointRadius: 4,
                    pointHoverRadius: 6,
                    backgroundColor: gradient,
                    fill: true,
                    tension: 0.35
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        backgroundColor: '#191a1f',
                        titleColor: '#fff',
                        bodyColor: '#9ca3af',
                        borderColor: 'rgba(255,255,255,0.1)',
                        borderWidth: 1,
                        padding: 12,
                        callbacks: {
                            label: function(context) {
                                return ' Doanh thu: ' + (context.raw || 0).toLocaleString('vi-VN') + '₫';
                            }
                        }
                    }
                },
                scales: {
                    x: {
                        grid: { color: 'rgba(255, 255, 255, 0.05)' },
                        ticks: { color: '#9ca3af' }
                    },
                    y: {
                        grid: { color: 'rgba(255, 255, 255, 0.05)' },
                        ticks: {
                            color: '#9ca3af',
                            callback: function(value) {
                                if (value >= 1000000) {
                                    return (value / 1000000) + 'M';
                                }
                                return value;
                            }
                        }
                    }
                }
            }
        });
    }

    // 2. Chart: Order Status Distribution (Doughnut Chart)
    const statusCanvas = document.getElementById('orderStatusChart');
    if (statusCanvas && window.chartStatusLabels && window.chartStatusValues) {
        const ctx = statusCanvas.getContext('2d');

        new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: window.chartStatusLabels,
                datasets: [{
                    data: window.chartStatusValues,
                    backgroundColor: [
                        '#f59e0b', // Chờ xác nhận (Vàng)
                        '#06b6d4', // Đã xác nhận (Cyan)
                        '#3b82f6', // Đang giao (Xanh lam)
                        '#10b981', // Hoàn thành (Xanh lá)
                        '#ef4444'  // Đã hủy (Đỏ)
                    ],
                    borderWidth: 2,
                    borderColor: '#212328'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '70%',
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            color: '#9ca3af',
                            boxWidth: 12,
                            padding: 14,
                            font: { family: 'Google Sans Text', size: 12 }
                        }
                    },
                    tooltip: {
                        backgroundColor: '#191a1f',
                        borderColor: 'rgba(255,255,255,0.1)',
                        borderWidth: 1,
                        padding: 10
                    }
                }
            }
        });
    }

    // 3. Confirm Delete Dialog
    document.querySelectorAll('.btn-confirm-delete').forEach(btn => {
        btn.addEventListener('click', (e) => {
            if (!confirm('Bạn có chắc chắn muốn xóa bản ghi này? Thao tác này không thể hoàn tác!')) {
                e.preventDefault();
            }
        });
    });
});

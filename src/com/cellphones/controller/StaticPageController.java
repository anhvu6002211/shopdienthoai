package com.cellphones.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet(name = "StaticPageController", urlPatterns = "/page")
public class StaticPageController extends HttpServlet {

    private static final Map<String, String[]> PAGES = new HashMap<>();

    static {
        PAGES.put("payment", new String[]{
            "Mua hàng và thanh toán Online",
            "payments",
            "<h3>1. Thanh toán khi nhận hàng (COD)</h3><p>Khách hàng được kiểm tra ngoại quan sản phẩm trước khi thanh toán trực tiếp cho nhân viên giao hàng trên toàn quốc.</p><h3>2. Chuyển khoản ngân hàng / VietQR</h3><p>Hỗ trợ quét mã VietQR tự động điền số tiền và mã đơn hàng tại bước thanh toán. Giảm thêm đến 2.000.000đ cho một số sản phẩm flagship.</p>"
        });
        PAGES.put("installment", new String[]{
            "Mua hàng trả góp 0% lãi suất",
            "credit_score",
            "<h3>Trả góp 0% qua thẻ tín dụng</h3><p>Áp dụng cho đơn hàng từ 3.000.000đ với hơn 25 ngân hàng đối tác tại Việt Nam, kỳ hạn linh hoạt 3 - 6 - 9 - 12 tháng.</p><h3>Trả góp qua công ty tài chính</h3><p>Duyệt hồ sơ nhanh trong 15 phút chỉ cần CCCD gắn chip, trả trước từ 10% giá trị máy.</p>"
        });
        PAGES.put("shipping", new String[]{
            "Chính sách giao hàng toàn quốc",
            "local_shipping",
            "<h3>Giao nhanh 2 giờ nội thành</h3><p>Miễn phí giao hàng siêu tốc 2 giờ cho đơn hàng từ 500.000đ tại TP.HCM, Hà Nội, Đà Nẵng và các thành phố lớn.</p><h3>Giao hàng liên tỉnh</h3><p>Thời gian nhận hàng từ 1 - 3 ngày làm việc qua đối tác vận chuyển uy tín, đóng gói chống sốc 2 lớp.</p>"
        });
        PAGES.put("warranty", new String[]{
            "Chính sách bảo hành và đổi trả",
            "verified_user",
            "<h3>1 đổi 1 trong 30 ngày</h3><p>Lỗi phần cứng do nhà sản xuất trong 30 ngày đầu được đổi ngay máy mới tương đương.</p><h3>Bảo hành chính hãng 12 tháng</h3><p>Tất cả điện thoại, laptop, máy tính bảng và phụ kiện đều được bảo hành chính hãng tại trung tâm ủy quyền toàn quốc.</p>"
        });
        PAGES.put("privacy", new String[]{
            "Chính sách bảo mật thông tin",
            "shield_lock",
            "<h3>Cam kết bảo mật dữ liệu</h3><p>Thông tin cá nhân, số điện thoại, địa chỉ và lịch sử đơn hàng của khách hàng chỉ được sử dụng cho mục đích giao hàng, bảo hành và chăm sóc Smember.</p><p>Chúng tôi không chia sẻ hoặc bán dữ liệu khách hàng cho bên thứ ba.</p>"
        });
        PAGES.put("b2b", new String[]{
            "Khách hàng doanh nghiệp (B2B)",
            "business_center",
            "<h3>Giải pháp thiết bị cho doanh nghiệp</h3><p>Cung cấp số lượng lớn điện thoại, laptop, máy tính bảng với chiết khấu riêng, xuất hóa đơn VAT đầy đủ và hỗ trợ kỹ thuật tận nơi.</p><p>Liên hệ hotline <strong>1800.2097</strong> hoặc email <strong>cskh@cellphones.com.vn</strong> để nhận báo giá.</p>"
        });
        PAGES.put("smember", new String[]{
            "Ưu đãi thành viên Smember",
            "workspace_premium",
            "<h3>Đặc quyền hạng thành viên</h3><p>Thành viên Smember được tích lũy điểm thưởng trên mỗi đơn hàng, giảm thêm 1% - 5% và nhận voucher sinh nhật hàng năm.</p><p>Sử dụng mã <code>CELLPHONES</code> (giảm 5%) hoặc <code>VIP10</code> (giảm 10%) ngay tại trang giỏ hàng.</p>"
        });
        PAGES.put("tradein", new String[]{
            "Thu cũ đổi mới - Lên đời giá hời",
            "currency_exchange",
            "<h3>Định giá nhanh trong 5 phút</h3><p>Hỗ trợ thu cũ iPhone, Samsung, MacBook, iPad với mức trợ giá lên đời hấp dẫn, không ép giá, kiểm tra minh bạch tại cửa hàng.</p>"
        });
        PAGES.put("warranty-center", new String[]{
            "Trung tâm bảo hành chính hãng",
            "build_circle",
            "<h3>Hệ thống tiếp nhận bảo hành toàn quốc</h3><p>Hơn 120 cửa hàng trên toàn quốc sẵn sàng tiếp nhận kiểm tra, vệ sinh máy miễn phí và gửi bảo hành chính hãng nhanh chóng.</p><p>Tổng đài hỗ trợ kỹ thuật &amp; bảo hành: <strong>1800.2064</strong> (8h00 - 21h00).</p>"
        });
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String[] data = PAGES.getOrDefault(name, PAGES.get("warranty"));
        request.setAttribute("pageTitle", data[0]);
        request.setAttribute("pageIcon", data[1]);
        request.setAttribute("pageContent", data[2]);
        request.getRequestDispatcher("/WEB-INF/views/client/static-page.jsp").forward(request, response);
    }
}

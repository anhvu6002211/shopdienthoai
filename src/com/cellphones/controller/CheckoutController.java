package com.cellphones.controller;

import com.cellphones.dao.OrderDAO;
import com.cellphones.dao.ProductDAO;
import com.cellphones.model.Cart;
import com.cellphones.model.CartItem;
import com.cellphones.model.Order;
import com.cellphones.model.OrderDetail;
import com.cellphones.model.Product;
import com.cellphones.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "CheckoutController", urlPatterns = "/checkout")
public class CheckoutController extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/client/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        String quickBuyProductId = request.getParameter("productId");
        String action = request.getParameter("action");
        if ("buyNow".equalsIgnoreCase(action) && quickBuyProductId != null) {
            try {
                Product p = productDAO.getProductById(Integer.parseInt(quickBuyProductId));
                if (p != null) {
                    if (cart == null) {
                        cart = new Cart();
                        session.setAttribute("cart", cart);
                    }
                    int qty = 1;
                    try {
                        qty = Math.max(1, Integer.parseInt(request.getParameter("quantity")));
                    } catch (Exception ignored) {}
                    cart.addItem(p, qty);
                    response.sendRedirect(request.getContextPath() + "/checkout");
                    return;
                }
            } catch (NumberFormatException ignored) {}
        }

        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        String customerName = request.getParameter("customerName");
        String customerPhone = request.getParameter("customerPhone");
        String customerEmail = request.getParameter("customerEmail");
        String shippingAddress = request.getParameter("shippingAddress");
        String note = request.getParameter("note");
        String paymentMethod = request.getParameter("paymentMethod");

        if (customerName == null || customerName.trim().isEmpty()
                || customerPhone == null || customerPhone.trim().isEmpty()
                || shippingAddress == null || shippingAddress.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Vui lòng điền đầy đủ họ tên, số điện thoại và địa chỉ giao hàng!");
            request.getRequestDispatcher("/WEB-INF/views/client/checkout.jsp").forward(request, response);
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        String orderCode = "CPX" + System.currentTimeMillis();

        Order order = new Order();
        order.setOrderCode(orderCode);
        order.setUserId(currentUser != null ? currentUser.getId() : null);
        order.setCustomerName(customerName.trim());
        order.setCustomerPhone(customerPhone.trim());
        order.setCustomerEmail(customerEmail != null ? customerEmail.trim() : "");
        order.setShippingAddress(shippingAddress.trim());
        order.setNote(note != null ? note.trim() : "");
        order.setPaymentMethod(paymentMethod != null && !paymentMethod.isEmpty() ? paymentMethod : "COD");
        order.setPaymentStatus("UNPAID");
        order.setTotalAmount(cart.getTotalAmount());
        order.setStatus("PENDING");

        List<OrderDetail> details = new ArrayList<>();
        for (CartItem ci : cart.getItems().values()) {
            OrderDetail d = new OrderDetail();
            d.setProductId(ci.getProduct().getId());
            d.setProductName(ci.getProduct().getName());
            d.setProductImage(ci.getProduct().getImage());
            d.setPrice(ci.getUnitPrice());
            d.setQuantity(ci.getQuantity());
            d.setTotal(ci.getSubtotal());
            details.add(d);
        }

        if (orderDAO.createOrder(order, details)) {
            cart.clear();
            request.setAttribute("order", order);
            if (!"COD".equalsIgnoreCase(order.getPaymentMethod())) {
                String addInfo = URLEncoder.encode(orderCode, StandardCharsets.UTF_8);
                String qrUrl = "https://img.vietqr.io/image/MB-0123456789-compact2.png?amount="
                        + order.getTotalAmount().longValue() + "&addInfo=" + addInfo;
                request.setAttribute("qrPaymentUrl", qrUrl);
            }
            request.getRequestDispatcher("/WEB-INF/views/client/order-success.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Không thể tạo đơn hàng. Vui lòng thử lại!");
            request.getRequestDispatcher("/WEB-INF/views/client/checkout.jsp").forward(request, response);
        }
    }
}

package com.cellphones.controller;

import com.cellphones.dao.ProductDAO;
import com.cellphones.model.Cart;
import com.cellphones.model.Product;
import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet(name = "CartController", urlPatterns = "/cart")
public class CartController extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/client/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");
        String ajaxParam = request.getParameter("ajax");
        boolean isAjax = "1".equals(ajaxParam) || "XMLHttpRequest".equals(request.getHeader("X-Requested-With"));

        boolean success = true;
        String message = "Cập nhật giỏ hàng thành công!";

        if ("add".equalsIgnoreCase(action)) {
            int productId = parseIntSafe(request.getParameter("productId"), 0);
            int quantity = parseIntSafe(request.getParameter("quantity"), 1);
            Product product = productDAO.getProductById(productId);
            if (product != null && product.getStock() > 0) {
                cart.addItem(product, Math.max(1, quantity));
                message = "Đã thêm " + product.getName() + " vào giỏ hàng!";
            } else {
                success = false;
                message = "Sản phẩm không tồn tại hoặc đã hết hàng!";
            }
        } else if ("update".equalsIgnoreCase(action)) {
            int productId = parseIntSafe(request.getParameter("productId"), 0);
            int quantity = parseIntSafe(request.getParameter("quantity"), 1);
            cart.updateItem(productId, quantity);
        } else if ("remove".equalsIgnoreCase(action)) {
            int productId = parseIntSafe(request.getParameter("productId"), 0);
            cart.removeItem(productId);
        } else if ("clear".equalsIgnoreCase(action)) {
            cart.clear();
        } else if ("coupon".equalsIgnoreCase(action)) {
            String couponCode = request.getParameter("couponCode");
            if (!cart.applyCoupon(couponCode)) {
                success = false;
                message = "Mã giảm giá không hợp lệ!";
            }
        }

        if (isAjax) {
            response.setContentType("application/json; charset=UTF-8");
            Map<String, Object> result = new HashMap<>();
            result.put("success", success);
            result.put("message", message);
            result.put("totalQuantity", cart.getTotalQuantity());
            response.getWriter().write(gson.toJson(result));
        } else {
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }

    private int parseIntSafe(String val, int fallback) {
        try {
            return Integer.parseInt(val);
        } catch (Exception e) {
            return fallback;
        }
    }
}

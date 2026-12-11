package com.cellphones.controller.admin;

import com.cellphones.dao.OrderDAO;
import com.cellphones.model.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "AdminOrderController", urlPatterns = "/admin/orders")
public class AdminOrderController extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("detail".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                Order order = orderDAO.getOrderById(id);
                if (order != null) {
                    request.setAttribute("order", order);
                    request.setAttribute("pageTitle", "Chi tiết đơn hàng " + order.getOrderCode());
                    request.getRequestDispatcher("/WEB-INF/views/admin/order-detail.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException ignored) {}
        }
        request.setAttribute("orders", orderDAO.getAllOrders());
        request.getRequestDispatcher("/WEB-INF/views/admin/orders.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("updateStatus".equalsIgnoreCase(action) || "update".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String status = request.getParameter("status");
                String paymentStatus = request.getParameter("paymentStatus");
                if (paymentStatus == null || paymentStatus.isEmpty()) {
                    Order existing = orderDAO.getOrderById(id);
                    paymentStatus = existing != null ? existing.getPaymentStatus() : "UNPAID";
                }
                orderDAO.updateOrderStatus(id, status, paymentStatus);
            } catch (Exception ignored) {}
        }
        String redirect = request.getParameter("redirect");
        if (redirect != null && !redirect.isEmpty()) {
            response.sendRedirect(redirect);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/orders");
        }
    }
}

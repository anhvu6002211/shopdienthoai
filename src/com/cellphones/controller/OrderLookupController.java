package com.cellphones.controller;

import com.cellphones.dao.OrderDAO;
import com.cellphones.model.Order;
import com.cellphones.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "OrderLookupController", urlPatterns = {"/lookup-order", "/my-orders"})
public class OrderLookupController extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        if ("/my-orders".equals(path)) {
            HttpSession session = request.getSession(false);
            User currentUser = session != null ? (User) session.getAttribute("currentUser") : null;
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login?redirect=" + request.getContextPath() + "/my-orders");
                return;
            }
            List<Order> orders = orderDAO.getOrdersByUserId(currentUser.getId());
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("/WEB-INF/views/client/my-orders.jsp").forward(request, response);
        } else {
            String code = request.getParameter("code");
            if (code != null && !code.trim().isEmpty()) {
                Order searchedOrder = orderDAO.getOrderByCode(code.trim());
                request.setAttribute("searchedOrder", searchedOrder);
            }
            request.getRequestDispatcher("/WEB-INF/views/client/lookup-order.jsp").forward(request, response);
        }
    }
}

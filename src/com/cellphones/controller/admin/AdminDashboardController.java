package com.cellphones.controller.admin;

import com.cellphones.dao.OrderDAO;
import com.cellphones.dao.ProductDAO;
import com.cellphones.dao.UserDAO;
import com.cellphones.model.Product;
import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet(name = "AdminDashboardController", urlPatterns = "/admin/dashboard")
public class AdminDashboardController extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();
    private final ProductDAO productDAO = new ProductDAO();
    private final UserDAO userDAO = new UserDAO();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("totalOrders", orderDAO.countOrders());
        request.setAttribute("totalProducts", productDAO.countProducts());
        request.setAttribute("totalUsers", userDAO.countUsers());

        BigDecimal rev = orderDAO.getTotalRevenue();
        DecimalFormatSymbols symbols = new DecimalFormatSymbols();
        symbols.setGroupingSeparator('.');
        DecimalFormat df = new DecimalFormat("#,###", symbols);
        request.setAttribute("totalRevenue", df.format(rev) + "₫");

        request.setAttribute("recentOrders", orderDAO.getRecentOrders(5));
        List<Product> topProducts = productDAO.filterProducts(null, null, null, null, null, "popular", 1, 5);
        request.setAttribute("topProducts", topProducts);

        Map<String, BigDecimal> monthly = orderDAO.getMonthlyRevenue();
        request.setAttribute("chartMonthsJson", gson.toJson(new ArrayList<>(monthly.keySet())));
        request.setAttribute("chartRevenuesJson", gson.toJson(new ArrayList<>(monthly.values())));

        Map<String, Integer> statusStats = orderDAO.getOrderStatusStats();
        request.setAttribute("chartStatusLabelsJson", gson.toJson(new ArrayList<>(statusStats.keySet())));
        request.setAttribute("chartStatusValuesJson", gson.toJson(new ArrayList<>(statusStats.values())));

        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }
}

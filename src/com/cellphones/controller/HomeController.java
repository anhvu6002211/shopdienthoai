package com.cellphones.controller;

import com.cellphones.dao.CategoryDAO;
import com.cellphones.dao.ProductDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "HomeController", urlPatterns = "/home")
public class HomeController extends HttpServlet {

    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("categories", categoryDAO.getActiveCategories());
        request.setAttribute("hotSaleProducts", productDAO.getHotSaleProducts(6));
        request.setAttribute("featuredProducts", productDAO.getFeaturedProducts(8));
        request.setAttribute("phoneProducts", productDAO.getProductsByCategory(1, 8));
        request.setAttribute("laptopProducts", productDAO.getProductsByCategory(2, 8));

        request.getRequestDispatcher("/WEB-INF/views/client/home.jsp").forward(request, response);
    }
}

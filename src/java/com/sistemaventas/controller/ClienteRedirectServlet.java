package com.sistemaventas.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class ClienteRedirectServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getPathInfo();
        
        if (request.getAttribute("processing") != null) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Redirección circular detectada");
            return;
        }
        
        request.setAttribute("processing", true);

        try {
            if (path == null || path.equals("/")) {
                request.getRequestDispatcher("/cliente/dashboard.jsp").forward(request, response);
                return;
            }

            switch (path) {
                case "/carrito":
                    request.getRequestDispatcher("/cliente/carrito.jsp").forward(request, response);
                    break;
                case "/catalogo":
                    request.getRequestDispatcher("/cliente/catalogo.jsp").forward(request, response);
                    break;
                case "/checkout":
                    request.getRequestDispatcher("/cliente/checkout.jsp").forward(request, response);
                    break;
                case "/historial":
                    if (request.getAttribute("redirected") == null) {
                        request.setAttribute("redirected", true);
                        response.sendRedirect(request.getContextPath() + "/compra?action=historial");
                    } else {
                        request.getRequestDispatcher("/cliente/historial-compras.jsp").forward(request, response);
                    }
                    break;
                case "/dashboard":
                    request.getRequestDispatcher("/cliente/dashboard.jsp").forward(request, response);
                    break;
                default:
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
                    break;
            }
        } finally {
            request.removeAttribute("processing");
        }
    }
}
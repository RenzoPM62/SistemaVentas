package com.sistemaventas.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LogoutServlet", urlPatterns = {"/logout"})
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("LogoutServlet: Cerrando sesion...");

        // Invalidar la sesión
        HttpSession session = request.getSession(false);
        if (session != null) {
            System.out.println("Invalidando sesión para usuario: " + session.getAttribute("usuario"));
            session.invalidate();
        }

        // Redirigir al login con mensaje de éxito
        response.sendRedirect("login.jsp?message=Sesión cerrada correctamente");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("LogoutServlet via POST");
        doGet(request, response);
    }
}

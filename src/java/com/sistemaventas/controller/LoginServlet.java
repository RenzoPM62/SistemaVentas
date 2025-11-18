package com.sistemaventas.controller;

import com.sistemaventas.dao.UsuarioDAO;
import com.sistemaventas.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {
    
    private UsuarioDAO usuarioDAO;
    
    @Override
    public void init() {
        usuarioDAO = new UsuarioDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        Usuario usuario = usuarioDAO.autenticar(username, password);
        
        if (usuario != null) {
            HttpSession session = request.getSession();
            session.setAttribute("usuario", usuario);
            
            // Redirigir según el rol
            switch (usuario.getRol()) {
                case "ADMIN":
                    response.sendRedirect("admin/dashboard.jsp");
                    break;
                case "VENDEDOR":
                    response.sendRedirect("vendedor/dashboard.jsp");
                    break;
                case "CLIENTE":
                    response.sendRedirect("cliente/catalogo.jsp");
                    break;
                default:
                    response.sendRedirect("login.jsp");
            }
        } else {
            request.setAttribute("error", "Credenciales inválidas");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
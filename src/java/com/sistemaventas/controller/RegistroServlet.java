package com.sistemaventas.controller;

import com.sistemaventas.dao.UsuarioDAO;
import com.sistemaventas.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "RegistroServlet", urlPatterns = {"/registro"})
public class RegistroServlet extends HttpServlet {

    private UsuarioDAO usuarioDAO;

    @Override
    public void init() {
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("=== REGISTRO SERVLET INICIADO ===");

        try {
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String email = request.getParameter("email");
            String nombreCompleto = request.getParameter("nombreCompleto");
            String telefono = request.getParameter("telefono");
            String confirmPassword = request.getParameter("confirmPassword");

            System.out.println("Datos recibidos:");
            System.out.println("Usuario: " + username);
            System.out.println("Email: " + email);
            System.out.println("Nombre: " + nombreCompleto);

            // Validar que las contraseñas coincidan
            if (!password.equals(confirmPassword)) {
                System.out.println("Error: Contraseñas no coinciden");
                response.sendRedirect("registro.jsp?error=Las contraseñas no coinciden");
                return;
            }

            // Validar campos obligatorios
            if (username == null || username.trim().isEmpty()
                    || password == null || password.trim().isEmpty()
                    || email == null || email.trim().isEmpty()) {
                System.out.println("Error: Campos obligatorios vacíos");
                response.sendRedirect("registro.jsp?error=Todos los campos obligatorios deben ser llenados");
                return;
            }

            // Crear nuevo usuario
            Usuario nuevoUsuario = new Usuario();
            nuevoUsuario.setUsername(username.trim());
            nuevoUsuario.setPassword(password.trim());
            nuevoUsuario.setEmail(email.trim());
            nuevoUsuario.setNombreCompleto(nombreCompleto != null ? nombreCompleto.trim() : null);
            nuevoUsuario.setTelefono(telefono != null ? telefono.trim() : null);
            nuevoUsuario.setRol("CLIENTE");

            // Registrar en la base de datos
            boolean exito = usuarioDAO.registrarUsuario(nuevoUsuario);

            if (exito) {
                System.out.println("Registro exitoso para: " + username);
                response.sendRedirect("login.jsp?success=Registro exitoso. Ahora puedes iniciar sesión");
            } else {
                System.out.println("Error en registro para: " + username);
                response.sendRedirect("registro.jsp?error=Error al registrar usuario. El usuario o email ya existen.");
            }

        } catch (Exception e) {
            System.out.println("Excepción en registro: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("registro.jsp?error=Error en el proceso de registro");
        }
    }
}

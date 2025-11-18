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
import java.time.LocalDate;

@WebServlet(name = "ConfiguracionServlet", urlPatterns = {"/configuracion"})
public class ConfiguracionServlet extends HttpServlet {
    
    private UsuarioDAO usuarioDAO;
    
    @Override
    public void init() {
        usuarioDAO = new UsuarioDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        
        if (usuario == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Recargar datos actualizados de la base de datos
        Usuario usuarioActualizado = usuarioDAO.obtenerPorId(usuario.getId());
        if (usuarioActualizado != null) {
            session.setAttribute("usuario", usuarioActualizado);
        }
        
        // CORREGIDO: Redirigir al JSP en la carpeta admin
        request.getRequestDispatcher("admin/configuracion.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        
        if (usuario == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            // Obtener datos del formulario
            usuario.setNombreCompleto(request.getParameter("nombreCompleto"));
            usuario.setTelefono(request.getParameter("telefono"));
            usuario.setDireccion(request.getParameter("direccion"));
            
            String fechaNacimientoStr = request.getParameter("fechaNacimiento");
            if (fechaNacimientoStr != null && !fechaNacimientoStr.isEmpty()) {
                usuario.setFechaNacimiento(LocalDate.parse(fechaNacimientoStr));
            } else {
                usuario.setFechaNacimiento(null);
            }
            
            usuario.setGenero(request.getParameter("genero"));
            
            // Actualizar en la base de datos
            boolean exito = usuarioDAO.actualizarDatosPersonales(usuario);
            
            if (exito) {
                // Actualizar usuario en sesión
                Usuario usuarioActualizado = usuarioDAO.obtenerPorId(usuario.getId());
                session.setAttribute("usuario", usuarioActualizado);
                
                // CORREGIDO: Redirigir al servlet (no al JSP)
                response.sendRedirect("configuracion?success=Datos actualizados correctamente");
            } else {
                response.sendRedirect("configuracion?error=Error al actualizar datos");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("configuracion?error=Error en los datos proporcionados");
        }
    }
}
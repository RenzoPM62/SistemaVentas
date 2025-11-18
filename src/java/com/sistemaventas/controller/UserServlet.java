package com.sistemaventas.controller;

import com.sistemaventas.dao.UsuarioDAO;
import com.sistemaventas.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "UserServlet", urlPatterns = {"/usuarios"})
public class UserServlet extends HttpServlet {
    
    private UsuarioDAO usuarioDAO;
    
    @Override
    public void init() {
        usuarioDAO = new UsuarioDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("editar".equals(action)) {
            mostrarFormularioEdicion(request, response);
        } else if ("eliminar".equals(action)) {
            eliminarUsuario(request, response);
        } else {
            listarUsuarios(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("crear".equals(action)) {
            crearUsuario(request, response);
        } else if ("actualizar".equals(action)) {
            actualizarUsuario(request, response);
        }
    }
    
    private void listarUsuarios(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Usuario> usuarios = usuarioDAO.obtenerTodos();
        request.setAttribute("usuarios", usuarios);
        request.getRequestDispatcher("admin/usuarios.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEdicion(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            int userId = Integer.parseInt(request.getParameter("id"));
            Usuario usuario = usuarioDAO.obtenerPorId(userId);
            
            if (usuario != null) {
                request.setAttribute("usuarioEditar", usuario);
                List<Usuario> usuarios = usuarioDAO.obtenerTodos();
                request.setAttribute("usuarios", usuarios);
                request.getRequestDispatcher("admin/usuarios.jsp").forward(request, response);
            } else {
                response.sendRedirect("usuarios?error=Usuario no encontrado");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("usuarios?error=ID de usuario inválido");
        }
    }
    
    private void crearUsuario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Usuario usuario = new Usuario();
        usuario.setUsername(request.getParameter("username"));
        usuario.setPassword(request.getParameter("password"));
        usuario.setEmail(request.getParameter("email"));
        usuario.setRol(request.getParameter("rol"));
        
        boolean exito = usuarioDAO.registrarUsuario(usuario);
        
        if (exito) {
            response.sendRedirect("usuarios?success=Usuario creado correctamente");
        } else {
            response.sendRedirect("usuarios?error=Error al crear usuario");
        }
    }
    
    private void actualizarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        
        try {
            int userId = Integer.parseInt(request.getParameter("id"));
            Usuario usuario = usuarioDAO.obtenerPorId(userId);
            
            if (usuario != null) {
                usuario.setUsername(request.getParameter("username"));
                usuario.setEmail(request.getParameter("email"));
                usuario.setRol(request.getParameter("rol"));
                
                // Solo actualizar password si se proporcionó uno nuevo
                String nuevoPassword = request.getParameter("password");
                if (nuevoPassword != null && !nuevoPassword.trim().isEmpty()) {
                    usuario.setPassword(nuevoPassword);
                }
                
                boolean exito = usuarioDAO.actualizarUsuario(usuario);
                
                if (exito) {
                    response.sendRedirect("usuarios?success=Usuario actualizado correctamente");
                } else {
                    response.sendRedirect("usuarios?error=Error al actualizar usuario");
                }
            } else {
                response.sendRedirect("usuarios?error=Usuario no encontrado");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("usuarios?error=ID de usuario inválido");
        }
    }
    
    private void eliminarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        
        try {
            int userId = Integer.parseInt(request.getParameter("id"));
            boolean exito = usuarioDAO.eliminarUsuario(userId);
            
            if (exito) {
                response.sendRedirect("usuarios?success=Usuario eliminado correctamente");
            } else {
                response.sendRedirect("usuarios?error=Error al eliminar usuario");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("usuarios?error=ID de usuario inválido");
        }
    }
}
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sistemaventas.controller;

import com.sistemaventas.dao.ProductoDAO;
import com.sistemaventas.model.Producto;
import com.sistemaventas.model.Usuario;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/carrito")
public class CarritoServlet extends HttpServlet {

    private ProductoDAO productoDAO;

    @Override
    public void init() {
        productoDAO = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        // Verificar que el usuario esté autenticado y sea CLIENTE
        if (usuario == null || !"CLIENTE".equals(usuario.getRol())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("remove".equals(action)) {
            // Eliminar producto del carrito
            removeFromCart(request, response, session);
        } else if ("update".equals(action)) {
            // Actualizar cantidad
            updateCartItem(request, response, session);
        } else if ("clear".equals(action)) {
            // Limpiar carrito
            clearCart(session);
            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp");
        } else {
            // Mostrar carrito
            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        // Verificar que el usuario esté autenticado y sea CLIENTE
        if (usuario == null || !"CLIENTE".equals(usuario.getRol())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            // Agregar producto al carrito
            addToCart(request, response, session);
        } else {
            response.sendRedirect(request.getContextPath() + "/cliente/catalogo.jsp");
        }
    }

    private void addToCart(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        try {
            int productoId = Integer.parseInt(request.getParameter("productoId"));
            int cantidad = Integer.parseInt(request.getParameter("cantidad"));

            // 1. Obtener el producto de la base de datos
            Producto producto = productoDAO.obtenerPorId(productoId);

            if (producto == null) {
                response.sendRedirect(request.getContextPath() + "/catalogo?error=Producto no encontrado");
                return;
            }

            // 2. Verificar stock disponible
            if (producto.getStock() < cantidad) {
                response.sendRedirect(request.getContextPath() + "/catalogo?error=Stock insuficiente. Disponible: " + producto.getStock());
                return;
            }

            // 3. Obtener o crear el carrito en la sesión
            List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");
            if (carrito == null) {
                carrito = new ArrayList<>();
                session.setAttribute("carrito", carrito);
            }

            // 4. Verificar si el producto ya está en el carrito
            boolean productoExistente = false;
            for (Producto item : carrito) {
                if (item.getId() == productoId) {
                    // Actualizar cantidad si ya existe
                    int nuevaCantidad = item.getCantidad() + cantidad;
                    if (producto.getStock() >= nuevaCantidad) {
                        item.setCantidad(nuevaCantidad);
                        productoExistente = true;
                    } else {
                        response.sendRedirect(request.getContextPath() + "/catalogo?error=Stock insuficiente para la cantidad solicitada");
                        return;
                    }
                    break;
                }
            }

            // 5. Si no existe, agregar nuevo producto al carrito
            if (!productoExistente) {
                // Crear una copia del producto para el carrito
                Producto productoCarrito = new Producto();
                productoCarrito.setId(producto.getId());
                productoCarrito.setNombre(producto.getNombre());
                productoCarrito.setDescripcion(producto.getDescripcion());
                productoCarrito.setPrecio(producto.getPrecio());
                productoCarrito.setCantidad(cantidad);
                productoCarrito.setStock(producto.getStock());
                productoCarrito.setCategoria(producto.getCategoria());
                productoCarrito.setImagen(producto.getImagen());

                carrito.add(productoCarrito);
            }

            // 6. Redirigir con mensaje de éxito
            String returnTo = request.getParameter("returnTo");
            String redirectUrl;

            if ("catalogo".equals(returnTo)) {
                redirectUrl = request.getContextPath() + "/catalogo?mensaje=Producto agregado al carrito";
            } else {
                redirectUrl = request.getContextPath() + "/cliente/carrito.jsp?mensaje=Producto agregado al carrito";
            }

            response.sendRedirect(redirectUrl);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/catalogo?error=Parámetros inválidos");
        }
    }

    private void removeFromCart(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        try {
            int productoId = Integer.parseInt(request.getParameter("productoId"));

            List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");
            if (carrito != null) {
                // Eliminar producto del carrito
                carrito.removeIf(producto -> producto.getId() == productoId);
            }

            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp?mensaje=Producto eliminado del carrito");

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp?error=Error al eliminar producto");
        }
    }

    private void updateCartItem(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        try {
            int productoId = Integer.parseInt(request.getParameter("productoId"));
            int nuevaCantidad = Integer.parseInt(request.getParameter("cantidad"));

            // Validar cantidad
            if (nuevaCantidad <= 0) {
                response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp?error=Cantidad inválida");
                return;
            }

            List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");
            if (carrito != null) {
                // Buscar producto en el carrito
                for (Producto producto : carrito) {
                    if (producto.getId() == productoId) {
                        // Obtener producto actualizado de la base de datos para validar stock
                        Producto productoTemp = productoDAO.obtenerPorId(productoId);

                        if (productoTemp != null && productoTemp.getStock() >= nuevaCantidad) {
                            producto.setCantidad(nuevaCantidad);
                            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp?mensaje=Cantidad actualizada");
                        } else {
                            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp?error=Stock insuficiente. Disponible: "
                                    + (productoTemp != null ? productoTemp.getStock() : 0));
                        }
                        return;
                    }
                }
            }

            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp?error=Producto no encontrado en el carrito");

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp?error=Parámetros inválidos");
        }
    }

    private void clearCart(HttpSession session) {
        session.removeAttribute("carrito");
    }

    public static BigDecimal calcularTotalCarrito(List<Producto> carrito) {
        if (carrito == null || carrito.isEmpty()) {
            return BigDecimal.ZERO;
        }

        BigDecimal total = BigDecimal.ZERO;
        for (Producto producto : carrito) {
            BigDecimal subtotal = producto.getPrecio().multiply(BigDecimal.valueOf(producto.getCantidad()));
            total = total.add(subtotal);
        }

        return total;
    }

    public static int obtenerCantidadTotalItems(List<Producto> carrito) {
        if (carrito == null || carrito.isEmpty()) {
            return 0;
        }

        return carrito.stream().mapToInt(Producto::getCantidad).sum();
    }
}

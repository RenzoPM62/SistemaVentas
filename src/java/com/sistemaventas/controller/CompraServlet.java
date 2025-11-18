package com.sistemaventas.controller;

import com.sistemaventas.dao.VentaDAO;
import com.sistemaventas.dao.ProductoDAO;
import com.sistemaventas.model.Venta;
import com.sistemaventas.model.DetalleVenta;
import com.sistemaventas.model.Producto;
import com.sistemaventas.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/compra")
public class CompraServlet extends HttpServlet {

    private VentaDAO ventaDAO;
    private ProductoDAO productoDAO;

    @Override
    public void init() {
        ventaDAO = new VentaDAO();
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

        if ("historial".equals(action)) {
            // Mostrar historial de compras del cliente
            mostrarHistorialCompras(request, response, usuario);
        } else if ("detalle".equals(action)) {
            // Mostrar detalle de una compra específica
            mostrarDetalleCompra(request, response, usuario);
        } else {
            // Por defecto, redirigir al historial
            mostrarHistorialCompras(request, response, usuario);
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

        if ("checkout".equals(action)) {
            // Procesar la compra (checkout)
            procesarCompra(request, response, session, usuario);
        } else {
            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp");
        }
    }

    private void procesarCompra(HttpServletRequest request, HttpServletResponse response,
            HttpSession session, Usuario usuario) throws IOException {

        List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");

        if (carrito == null || carrito.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp?error=El carrito está vacío");
            return;
        }

        String errorStock = validarStockDisponible(carrito);
        if (errorStock != null) {
            response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp?error=" + errorStock);
            return;
        }

        try {
            Venta venta = new Venta();
            venta.setClienteId(usuario.getId());
            venta.setVendedorId(1); // Vendedor por defecto
            venta.setFechaVenta(LocalDateTime.now());
            venta.setTotal(calcularTotalCarrito(carrito));
            venta.setEstado("CONFIRMADO");

            List<DetalleVenta> detalles = new ArrayList<>();
            for (Producto producto : carrito) {
                DetalleVenta detalle = new DetalleVenta();
                detalle.setProductoId(producto.getId());
                detalle.setCantidad(producto.getCantidad());
                detalle.setPrecioUnitario(producto.getPrecio());
                detalle.setSubtotal(producto.getPrecio().multiply(BigDecimal.valueOf(producto.getCantidad())));
                detalles.add(detalle);
            }

            // Registrar venta
            boolean exito = ventaDAO.registrarVenta(venta, detalles);

            if (exito) {
                session.removeAttribute("carrito");
                response.sendRedirect(request.getContextPath() + "/compra?action=historial&mensaje=Compra realizada exitosamente");
            } else {
                response.sendRedirect(request.getContextPath() + "/cliente/checkout.jsp?error=Error al procesar la compra");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/cliente/checkout.jsp?error=Error interno del sistema");
        }
    }

    private void mostrarHistorialCompras(HttpServletRequest request, HttpServletResponse response, Usuario usuario)
            throws ServletException, IOException {

        try {
            // Obtener historial de compras del cliente
            List<Venta> compras = ventaDAO.obtenerVentasPorCliente(usuario.getId());

            request.setAttribute("compras", compras);
            request.getRequestDispatcher("/cliente/historial-compras.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/cliente/catalogo.jsp?error=Error al cargar el historial");
        }
    }

    private void mostrarDetalleCompra(HttpServletRequest request, HttpServletResponse response, Usuario usuario)
            throws ServletException, IOException {

        try {
            int ventaId = Integer.parseInt(request.getParameter("id"));

            // Obtener venta con detalles
            Venta venta = ventaDAO.obtenerVentaConDetalles(ventaId);

            // Verificar que la venta pertenezca al cliente
            if (venta == null || venta.getClienteId() != usuario.getId()) {
                response.sendRedirect(request.getContextPath() + "/compra?action=historial&error=Venta no encontrada");
                return;
            }

            request.setAttribute("venta", venta);
            request.getRequestDispatcher("/cliente/detalle-compra.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/compra?action=historial&error=ID de venta inválido");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/compra?action=historial&error=Error al cargar el detalle");
        }
    }

    private String validarStockDisponible(List<Producto> carrito) {
        StringBuilder errores = new StringBuilder();

        for (Producto itemCarrito : carrito) {
            Producto productoTemp = productoDAO.obtenerPorId(itemCarrito.getId());

            if (productoTemp == null || !productoTemp.isActivo()) {
                errores.append("El producto '").append(itemCarrito.getNombre()).append("' ya no está disponible. ");
            } else if (productoTemp.getStock() < itemCarrito.getCantidad()) {
                errores.append("Stock insuficiente para '").append(itemCarrito.getNombre())
                        .append("'. Disponible: ").append(productoTemp.getStock())
                        .append(", Solicitado: ").append(itemCarrito.getCantidad()).append(". ");
            }
        }

        return errores.length() > 0 ? errores.toString() : null;
    }

    private BigDecimal calcularTotalCarrito(List<Producto> carrito) {
        BigDecimal total = BigDecimal.ZERO;

        for (Producto producto : carrito) {
            BigDecimal subtotal = producto.getPrecio().multiply(BigDecimal.valueOf(producto.getCantidad()));
            total = total.add(subtotal);
        }

        return total;
    }
}

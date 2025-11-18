package com.sistemaventas.controller;

import com.sistemaventas.dao.ProductoDAO;
import com.sistemaventas.dao.UsuarioDAO;
import com.sistemaventas.dao.VentaDAO;
import com.sistemaventas.model.*;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;


@WebServlet(name = "VentaServlet", urlPatterns = {"/ventas"})
public class VentaServlet extends HttpServlet {

    private VentaDAO ventaDAO;
    private UsuarioDAO usuarioDAO;
    private ProductoDAO productoDAO;

    @Override
    public void init() {
        ventaDAO = new VentaDAO();
        usuarioDAO = new UsuarioDAO();
        productoDAO = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null || !"VENDEDOR".equals(usuario.getRol())) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("historial".equals(action)) {
            mostrarHistorial(request, response, usuario);
        } else if ("detalle".equals(action)) {
            mostrarDetalleVenta(request, response);
        } else {
            mostrarFormularioVenta(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null || !"VENDEDOR".equals(usuario.getRol())) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("registrar".equals(action)) {
            registrarVenta(request, response, usuario);
        }
    }

    private void mostrarFormularioVenta(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Usuario> clientes = usuarioDAO.obtenerClientes();
        List<Producto> productos = productoDAO.obtenerTodos();

        request.setAttribute("clientes", clientes);
        request.setAttribute("productos", productos);
        request.getRequestDispatcher("vendedor/registrar-venta.jsp").forward(request, response);
    }

    private void mostrarHistorial(HttpServletRequest request, HttpServletResponse response, Usuario usuario)
            throws ServletException, IOException {

        List<Venta> ventas = ventaDAO.obtenerVentasPorVendedor(usuario.getId());
        request.setAttribute("ventas", ventas);
        request.getRequestDispatcher("vendedor/historial-ventas.jsp").forward(request, response);
    }

    private void mostrarDetalleVenta(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int ventaId = Integer.parseInt(request.getParameter("id"));
            Venta venta = ventaDAO.obtenerVentaConDetalles(ventaId);

            if (venta != null) {
                request.setAttribute("venta", venta);
                request.getRequestDispatcher("vendedor/detalle-venta.jsp").forward(request, response);
            } else {
                response.sendRedirect("ventas?action=historial&error=Venta no encontrada");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("ventas?action=historial&error=ID de venta inválido");
        }
    }

    private void registrarVenta(HttpServletRequest request, HttpServletResponse response, Usuario vendedor)
            throws ServletException, IOException {

        try {
            int clienteId = Integer.parseInt(request.getParameter("clienteId"));

            // Obtener productos y cantidades del formulario
            String[] productoIds = request.getParameterValues("productoId");
            String[] cantidades = request.getParameterValues("cantidad");

            if (productoIds == null || cantidades == null || productoIds.length == 0) {
                response.sendRedirect("ventas?error=Debe seleccionar al menos un producto");
                return;
            }

            List<DetalleVenta> detalles = new ArrayList<>();
            BigDecimal totalVenta = BigDecimal.ZERO;

            // Procesar cada producto
            for (int i = 0; i < productoIds.length; i++) {
                int productoId = Integer.parseInt(productoIds[i]);
                int cantidad = Integer.parseInt(cantidades[i]);

                if (cantidad > 0) {
                    Producto producto = productoDAO.obtenerPorId(productoId);

                    if (producto != null && producto.getStock() >= cantidad) {
                        BigDecimal subtotal = producto.getPrecio().multiply(new BigDecimal(cantidad));

                        DetalleVenta detalle = new DetalleVenta();
                        detalle.setProductoId(productoId);
                        detalle.setCantidad(cantidad);
                        detalle.setPrecioUnitario(producto.getPrecio());
                        detalle.setSubtotal(subtotal);

                        detalles.add(detalle);
                        totalVenta = totalVenta.add(subtotal);
                    } else {
                        response.sendRedirect("ventas?error=Stock insuficiente para el producto: " + producto.getNombre());
                        return;
                    }
                }
            }

            if (detalles.isEmpty()) {
                response.sendRedirect("ventas?error=Debe ingresar cantidades válidas");
                return;
            }

            // Crear la venta
            Venta venta = new Venta();
            venta.setClienteId(clienteId);
            venta.setVendedorId(vendedor.getId());
            venta.setTotal(totalVenta);
            venta.setEstado("COMPLETADA");

            // Registrar en la base de datos
            boolean exito = ventaDAO.registrarVenta(venta, detalles);

            if (exito) {
                response.sendRedirect("ventas?action=historial&success=Venta registrada correctamente");
            } else {
                response.sendRedirect("ventas?error=Error al registrar la venta");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ventas?error=Error en los datos de la venta");
        }
    }
}

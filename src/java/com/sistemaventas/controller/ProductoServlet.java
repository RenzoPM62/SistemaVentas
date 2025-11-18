package com.sistemaventas.controller;

import com.sistemaventas.dao.ProductoDAO;
import com.sistemaventas.model.Producto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet(name = "ProductoServlet", urlPatterns = {"/productos"})
public class ProductoServlet extends HttpServlet {

    private ProductoDAO productoDAO;

    @Override
    public void init() {
        productoDAO = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("editar".equals(action)) {
            mostrarFormularioEdicion(request, response);
        } else if ("eliminar".equals(action)) {
            eliminarProducto(request, response);
        } else if ("buscar".equals(action)) {
            buscarProductos(request, response);
        } else if ("reactivar".equals(action)) {
            reactivarProducto(request, response);
        } else {
            listarProductos(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("crear".equals(action)) {
            crearProducto(request, response);
        } else if ("actualizar".equals(action)) {
            actualizarProducto(request, response);
        }
    }

    private void listarProductos(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Producto> productos = productoDAO.obtenerTodos();
        request.setAttribute("productos", productos);
        request.getRequestDispatcher("admin/productos.jsp").forward(request, response);
    }

    private void buscarProductos(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String criterio = request.getParameter("criterio");
        String categoria = request.getParameter("categoria");
        String estado = request.getParameter("estado");

        List<Producto> productos = productoDAO.buscarProductos(criterio, categoria, estado);
        request.setAttribute("productos", productos);
        request.setAttribute("criterioBusqueda", criterio);
        request.setAttribute("categoriaBusqueda", categoria);
        request.setAttribute("estadoBusqueda", estado);

        request.getRequestDispatcher("admin/productos.jsp").forward(request, response);
    }

    private void mostrarFormularioEdicion(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int productoId = Integer.parseInt(request.getParameter("id"));
            Producto producto = productoDAO.obtenerPorId(productoId);

            if (producto != null) {
                request.setAttribute("productoEditar", producto);
                List<Producto> productos = productoDAO.obtenerTodos();
                request.setAttribute("productos", productos);
                request.getRequestDispatcher("admin/productos.jsp").forward(request, response);
            } else {
                response.sendRedirect("productos?error=Producto no encontrado");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("productos?error=ID de producto inválido");
        }
    }

    private void crearProducto(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Producto producto = new Producto();
            producto.setNombre(request.getParameter("nombre"));
            producto.setDescripcion(request.getParameter("descripcion"));
            producto.setPrecio(new BigDecimal(request.getParameter("precio")));
            producto.setStock(Integer.parseInt(request.getParameter("stock")));
            producto.setCategoria(request.getParameter("categoria"));
            producto.setImagen(request.getParameter("imagen"));

            boolean exito = productoDAO.agregarProducto(producto);

            if (exito) {
                response.sendRedirect("productos?success=Producto creado correctamente");
            } else {
                response.sendRedirect("productos?error=Error al crear producto");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("productos?error=Error en los datos del producto");
        }
    }

    private void actualizarProducto(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            int productoId = Integer.parseInt(request.getParameter("id"));
            Producto producto = productoDAO.obtenerPorId(productoId);

            if (producto != null) {
                producto.setNombre(request.getParameter("nombre"));
                producto.setDescripcion(request.getParameter("descripcion"));
                producto.setPrecio(new BigDecimal(request.getParameter("precio")));
                producto.setStock(Integer.parseInt(request.getParameter("stock")));
                producto.setCategoria(request.getParameter("categoria"));
                producto.setImagen(request.getParameter("imagen"));

                boolean exito = productoDAO.actualizarProducto(producto);

                if (exito) {
                    response.sendRedirect("productos?success=Producto actualizado correctamente");
                } else {
                    response.sendRedirect("productos?error=Error al actualizar producto");
                }
            } else {
                response.sendRedirect("productos?error=Producto no encontrado");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("productos?error=Error en los datos proporcionados");
        }
    }

    private void eliminarProducto(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            int productoId = Integer.parseInt(request.getParameter("id"));
            boolean exito = productoDAO.eliminarProducto(productoId);

            if (exito) {
                response.sendRedirect("productos?success=Producto eliminado correctamente");
            } else {
                response.sendRedirect("productos?error=Error al eliminar producto");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("productos?error=ID de producto inválido");
        }
    }

    private void reactivarProducto(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            int productoId = Integer.parseInt(request.getParameter("id"));
            boolean exito = productoDAO.reactivarProducto(productoId);

            if (exito) {
                response.sendRedirect("productos?success=Producto reactivado correctamente");
            } else {
                response.sendRedirect("productos?error=Error al reactivar producto");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("productos?error=ID de producto inválido");
        }
    }
}

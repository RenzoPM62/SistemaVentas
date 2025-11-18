package com.sistemaventas.controller;

import com.sistemaventas.dao.ProductoDAO;
import com.sistemaventas.model.Producto;
import com.sistemaventas.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/catalogo")
public class CatalogoServlet extends HttpServlet {

    private ProductoDAO productoDAO;

    @Override
    public void init() {
        productoDAO = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("=== CATALOGO SERVLET EJECUTADO ===");

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        if ("CLIENTE".equals(usuario.getRol())) {
            mostrarCatalogoCliente(request, response);
        } else {
            String dashboard = "ADMIN".equals(usuario.getRol())
                    ? "/admin/dashboard.jsp" : "/vendedor/dashboard.jsp";
            response.sendRedirect(request.getContextPath() + dashboard);
        }
    }

    private void mostrarCatalogoCliente(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Obtener parámetros de filtro
            String categoria = request.getParameter("categoria");
            String busqueda = request.getParameter("busqueda");
            String ordenar = request.getParameter("ordenar");

            List<Producto> productos;

            // Usar SOLO la base de datos
            if (busqueda != null && !busqueda.trim().isEmpty()) {
                productos = productoDAO.buscarProductos(busqueda, categoria, "activo");
            } else if (categoria != null && !categoria.isEmpty()) {
                productos = productoDAO.obtenerPorCategoria(categoria);
            } else {
                productos = productoDAO.obtenerTodos();
            }

            System.out.println("Productos cargados desde BD: " + productos.size());

            // Aplicar ordenamiento
            if (ordenar != null && !ordenar.isEmpty()) {
                productos = ordenarProductos(new ArrayList<>(productos), ordenar);
            }

            // Establecer atributos
            request.setAttribute("productos", productos);
            request.setAttribute("categoriaSeleccionada", categoria);
            request.setAttribute("terminoBusqueda", busqueda);
            request.setAttribute("ordenSeleccionado", ordenar);

            // Obtener categorías
            List<String> categorias = productos.stream()
                    .map(Producto::getCategoria)
                    .distinct()
                    .sorted()
                    .toList();
            request.setAttribute("categorias", categorias);

            request.getRequestDispatcher("/cliente/catalogo.jsp").forward(request, response);

        } catch (Exception e) {
            System.out.println("ERROR en catalogo: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/cliente/catalogo.jsp?error=Error al cargar el catálogo");
        }
    }

    private List<Producto> ordenarProductos(List<Producto> productos, String criterio) {
        switch (criterio) {
            case "precio_asc":
                productos.sort((p1, p2) -> p1.getPrecio().compareTo(p2.getPrecio()));
                break;
            case "precio_desc":
                productos.sort((p1, p2) -> p2.getPrecio().compareTo(p1.getPrecio()));
                break;
            case "nombre_asc":
                productos.sort((p1, p2) -> p1.getNombre().compareToIgnoreCase(p2.getNombre()));
                break;
            case "nombre_desc":
                productos.sort((p1, p2) -> p2.getNombre().compareToIgnoreCase(p1.getNombre()));
                break;
            case "stock_desc":
                productos.sort((p1, p2) -> Integer.compare(p2.getStock(), p1.getStock()));
                break;
            default:
                productos.sort((p1, p2) -> p1.getNombre().compareToIgnoreCase(p2.getNombre()));
                break;
        }
        return productos;
    }
}

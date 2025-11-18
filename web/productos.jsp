<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%@ page import="com.sistemaventas.model.Producto" %>
<%@ page import="java.util.List" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Productos</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container">
                <a class="navbar-brand" href="#">Sistema de Ventas</a>
                <span class="navbar-text ms-auto">
                    Bienvenido, <%= usuario.getUsername() %> (<%= usuario.getRol() %>)
                </span>
                <a href="logout" class="btn btn-outline-light ms-3">Cerrar Sesión</a>
            </div>
        </nav>

        <div class="container mt-4">
            <h2>Catálogo de Productos</h2>

            <% if ("ADMIN".equals(usuario.getRol()) || "VENDEDOR".equals(usuario.getRol())) { %>
            <div class="mb-3">
                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#agregarProductoModal">
                    Agregar Producto
                </button>
            </div>
            <% } %>

            <div class="row">
                <%
                    if (productos != null) {
                        for (Producto producto : productos) {
                %>
                <div class="col-md-4 mb-3">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title"><%= producto.getNombre() %></h5>
                            <p class="card-text"><%= producto.getDescripcion() %></p>
                            <p class="card-text"><strong>Precio: $<%= producto.getPrecio() %></strong></p>
                            <p class="card-text">Stock: <%= producto.getStock() %></p>
                            <p class="card-text">Categoría: <%= producto.getCategoria() %></p>
                            <% if ("CLIENTE".equals(usuario.getRol())) { %>
                            <button class="btn btn-success btn-sm">Comprar</button>
                            <% } %>
                        </div>
                    </div>
                </div>
                <%
                        }
                    }
                %>
            </div>
        </div>

        <!-- Modal para agregar producto -->
        <% if ("ADMIN".equals(usuario.getRol()) || "VENDEDOR".equals(usuario.getRol())) { %>
        <div class="modal fade" id="agregarProductoModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Agregar Producto</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <form action="productos" method="post">
                        <input type="hidden" name="action" value="agregar">
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label">Nombre</label>
                                <input type="text" name="nombre" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Descripción</label>
                                <textarea name="descripcion" class="form-control" required></textarea>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Precio</label>
                                <input type="number" step="0.01" name="precio" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Stock</label>
                                <input type="number" name="stock" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Categoría</label>
                                <input type="text" name="categoria" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Imagen (URL)</label>
                                <input type="text" name="imagen" class="form-control">
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn btn-primary">Agregar</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <% } %>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
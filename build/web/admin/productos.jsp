<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%@ page import="com.sistemaventas.model.Producto" %>
<%@ page import="java.util.List" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || (!"ADMIN".equals(usuario.getRol()) && !"VENDEDOR".equals(usuario.getRol()))) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    Producto productoEditar = (Producto) request.getAttribute("productoEditar");
    
    String criterioBusqueda = (String) request.getAttribute("criterioBusqueda");
    String categoriaBusqueda = (String) request.getAttribute("categoriaBusqueda");
    String estadoBusqueda = (String) request.getAttribute("estadoBusqueda");
    
    if (criterioBusqueda == null) criterioBusqueda = "";
    if (categoriaBusqueda == null) categoriaBusqueda = "";
    if (estadoBusqueda == null) estadoBusqueda = "";
    
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gestión de Productos - Tech. ServNet</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <style>
            .modern-card {
                background: white;
                border-radius: 12px;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
                border: 1px solid #e5e7eb;
                overflow: hidden;
            }

            .table-modern th {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                font-weight: 600;
                border: none;
                padding: 1rem;
            }

            .table-modern td {
                padding: 1rem;
                vertical-align: middle;
                border-color: #e5e7eb;
            }

            .btn-action {
                border-radius: 6px;
                font-weight: 500;
                transition: all 0.3s ease;
            }

            .btn-action:hover {
                transform: translateY(-1px);
            }

            .page-header {
                background: linear-gradient(135deg, #10b981 0%, #059669 100%);
                color: white;
                padding: 2rem 0;
                margin-bottom: 2rem;
                border-radius: 0 0 15px 15px;
            }

            .product-image {
                width: 60px;
                height: 60px;
                object-fit: cover;
                border-radius: 8px;
                border: 2px solid #e5e7eb;
            }

            .stock-low {
                color: #ef4444;
                font-weight: 600;
            }

            .stock-medium {
                color: #f59e0b;
                font-weight: 600;
            }

            .stock-high {
                color: #10b981;
                font-weight: 600;
            }

            .search-box {
                background: white;
                border-radius: 12px;
                padding: 1.5rem;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
                margin-bottom: 1.5rem;
            }
        </style>
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />
        <jsp:include page="../components/back-button.jsp" />

        <div class="container-fluid">
            <!-- Header de la página -->
            <div class="page-header">
                <div class="container">
                    <div class="row align-items-center">
                        <div class="col">
                            <h1 class="display-6 fw-bold mb-2">
                                <i class="bi bi-box-seam me-2"></i>Gestión de Productos
                            </h1>
                            <p class="lead mb-0 opacity-75">Administra el catálogo de productos</p>
                        </div>
                        <div class="col-auto">
                            <button class="btn btn-light btn-lg" data-bs-toggle="modal" data-bs-target="#crearProductoModal">
                                <i class="bi bi-plus-circle me-2"></i>Nuevo Producto
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="container">
                <!-- Mensajes de éxito/error -->
                <% 
                    String success = request.getParameter("success");
                    String error = request.getParameter("error");
                    if (success != null) { 
                %>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle me-2"></i><%= success %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% } %>
                <% if (error != null) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle me-2"></i><%= error %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% } %>

                <!-- Filtros y búsqueda MEJORADO -->
                <div class="search-box">
                    <form action="<%= contextPath %>/productos" method="get" class="row g-3 align-items-end">
                        <input type="hidden" name="action" value="buscar">
                        <div class="col-md-4">
                            <label class="form-label fw-medium">Buscar producto</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0">
                                    <i class="bi bi-search"></i>
                                </span>
                                <input type="text" class="form-control border-start-0" name="criterio" 
                                       value="<%= criterioBusqueda %>" placeholder="Nombre o descripción...">
                            </div>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-medium">Categoría</label>
                            <select class="form-select" name="categoria">
                                <option value="">Todas las categorías</option>
                                <option value="Tecnología" <%= "Tecnología".equals(categoriaBusqueda) ? "selected" : "" %>>Tecnología</option>
                                <option value="Audio" <%= "Audio".equals(categoriaBusqueda) ? "selected" : "" %>>Audio</option>
                                <option value="Electrodomésticos" <%= "Electrodomésticos".equals(categoriaBusqueda) ? "selected" : "" %>>Electrodomésticos</option>
                                <option value="Hogar" <%= "Hogar".equals(categoriaBusqueda) ? "selected" : "" %>>Hogar</option>
                                <option value="Oficina" <%= "Oficina".equals(categoriaBusqueda) ? "selected" : "" %>>Oficina</option>
                                <option value="Deportes" <%= "Deportes".equals(categoriaBusqueda) ? "selected" : "" %>>Deportes</option>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-medium">Estado</label>
                            <select class="form-select" name="estado">
                                <option value="">Todos los estados</option>
                                <option value="activo" <%= "activo".equals(estadoBusqueda) ? "selected" : "" %>>Activos</option>
                                <option value="inactivo" <%= "inactivo".equals(estadoBusqueda) ? "selected" : "" %>>Inactivos</option>
                            </select>
                        </div>
                        <div class="col-md-2">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="bi bi-funnel me-1"></i>Filtrar
                            </button>
                        </div>
                        <% if (!criterioBusqueda.isEmpty() || !categoriaBusqueda.isEmpty() || !estadoBusqueda.isEmpty()) { %>
                        <div class="col-12">
                            <a href="<%= contextPath %>/productos" class="btn btn-outline-secondary btn-sm">
                                <i class="bi bi-x-circle me-1"></i>Limpiar filtros
                            </a>
                        </div>
                        <% } %>
                    </form>
                </div>

                <div class="modern-card">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-modern table-hover">
                                <thead>
                                    <tr>
                                        <th>Imagen</th>
                                        <th>Producto</th>
                                        <th>Precio</th>
                                        <th>Stock</th>
                                        <th>Categoría</th>
                                        <th>Estado</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if (productos != null && !productos.isEmpty()) { 
                                        for (Producto producto : productos) { 
                                            String stockClass = "";
                                            if (producto.getStock() <= 5) {
                                                stockClass = "stock-low";
                                            } else if (producto.getStock() <= 15) {
                                                stockClass = "stock-medium";
                                            } else {
                                                stockClass = "stock-high";
                                            }
                                    %>
                                    <tr>
                                        <td>
                                            <% if (producto.getImagen() != null && !producto.getImagen().isEmpty()) { %>
                                            <img src="<%= producto.getImagen() %>" alt="<%= producto.getNombre() %>" class="product-image">
                                            <% } else { %>
                                            <div class="product-image bg-light d-flex align-items-center justify-content-center">
                                                <i class="bi bi-image text-muted"></i>
                                            </div>
                                            <% } %>
                                        </td>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <div class="bg-success bg-opacity-10 rounded p-2 me-3">
                                                    <i class="bi bi-box text-success"></i>
                                                </div>
                                                <div>
                                                    <div class="fw-medium"><%= producto.getNombre() %></div>
                                                    <small class="text-muted"><%= producto.getDescripcion() != null ? producto.getDescripcion() : "Sin descripción" %></small>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="fw-bold text-success">$<%= producto.getPrecio() %></span>
                                        </td>
                                        <td>
                                            <span class="<%= stockClass %>">
                                                <i class="bi bi-box me-1"></i><%= producto.getStock() %> unidades
                                            </span>
                                        </td>
                                        <td>
                                            <span class="badge bg-info">
                                                <i class="bi bi-tag me-1"></i>
                                                <%= producto.getCategoria() != null ? producto.getCategoria() : "Sin categoría" %>
                                            </span>
                                        </td>
                                        <td>
                                            <% if (producto.isActivo()) { %>
                                            <span class="badge bg-success">
                                                <i class="bi bi-check-circle me-1"></i>Activo
                                            </span>
                                            <% } else { %>
                                            <span class="badge bg-secondary">
                                                <i class="bi bi-x-circle me-1"></i>Inactivo
                                            </span>
                                            <% } %>
                                        </td>
                                        <td>
                                            <div class="btn-group btn-group-sm">
                                                <button class="btn btn-outline-warning btn-action" 
                                                        data-bs-toggle="modal" 
                                                        data-bs-target="#editarProductoModal"
                                                        onclick="cargarDatosEdicion(
                                                        <%= producto.getId() %>,
                                                                    '<%= producto.getNombre().replace("'", "\\'") %>',
                                                                    '<%= producto.getDescripcion() != null ? producto.getDescripcion().replace("'", "\\'") : "" %>',
                                                        <%= producto.getPrecio() %>,
                                                        <%= producto.getStock() %>,
                                                                    '<%= producto.getCategoria() != null ? producto.getCategoria() : "" %>',
                                                                    '<%= producto.getImagen() != null ? producto.getImagen() : "" %>'
                                                                    )">
                                                    <i class="bi bi-pencil"></i> Editar
                                                </button>
                                                <% if (producto.isActivo()) { %>
                                                <a href="<%= contextPath %>/productos?action=eliminar&id=<%= producto.getId() %>" 
                                                   class="btn btn-outline-danger btn-action"
                                                   onclick="return confirm('¿Estás seguro de eliminar este producto?')">
                                                    <i class="bi bi-trash"></i> Eliminar
                                                </a>
                                                <% } else { %>
                                                <a href="<%= contextPath %>/productos?action=reactivar&id=<%= producto.getId() %>" 
                                                   class="btn btn-outline-success btn-action"
                                                   onclick="return confirm('¿Estás seguro de reactivar este producto?')">
                                                    <i class="bi bi-arrow-clockwise"></i> Reactivar
                                                </a>
                                                <% } %>
                                            </div>
                                        </td>
                                    </tr>
                                    <% } 
                                } else { %>
                                    <tr>
                                        <td colspan="7" class="text-center py-4">
                                            <i class="bi bi-inbox display-1 text-muted"></i>
                                            <h5 class="text-muted mt-3">No hay productos registrados</h5>
                                            <p class="text-muted">
                                                <% if (!criterioBusqueda.isEmpty() || !categoriaBusqueda.isEmpty() || !estadoBusqueda.isEmpty()) { %>
                                                No se encontraron productos con los filtros aplicados.
                                                <% } else { %>
                                                Comienza agregando tu primer producto al catálogo.
                                                <% } %>
                                            </p>
                                            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#crearProductoModal">
                                                <i class="bi bi-plus-circle me-2"></i>Crear Primer Producto
                                            </button>
                                        </td>
                                    </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Modal Crear Producto -->
        <div class="modal fade" id="crearProductoModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="bi bi-plus-circle me-2"></i>Nuevo Producto
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <form action="<%= contextPath %>/productos" method="post">
                        <input type="hidden" name="action" value="crear">
                        <div class="modal-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Nombre del Producto</label>
                                        <input type="text" name="nombre" class="form-control" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Categoría</label>
                                        <select name="categoria" class="form-control" required>
                                            <option value="">Seleccionar categoría</option>
                                            <option value="Tecnología">Tecnología</option>
                                            <option value="Audio">Audio</option>
                                            <option value="Electrodomésticos">Electrodomésticos</option>
                                            <option value="Hogar">Hogar</option>
                                            <option value="Oficina">Oficina</option>
                                            <option value="Deportes">Deportes</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Descripción</label>
                                <textarea name="descripcion" class="form-control" rows="3" required></textarea>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Precio</label>
                                        <div class="input-group">
                                            <span class="input-group-text">$</span>
                                            <input type="number" step="0.01" name="precio" class="form-control" required>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Stock Inicial</label>
                                        <input type="number" name="stock" class="form-control" required>
                                    </div>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">URL de Imagen (opcional)</label>
                                <input type="url" name="imagen" class="form-control" placeholder="https://ejemplo.com/imagen.jpg">
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn btn-success">Crear Producto</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Modal Editar Producto -->
        <div class="modal fade" id="editarProductoModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="bi bi-pencil me-2"></i>Editar Producto
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <form action="<%= contextPath %>/productos" method="post">
                        <input type="hidden" name="action" value="actualizar">
                        <input type="hidden" name="id" id="editarProductoId">
                        <div class="modal-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Nombre del Producto</label>
                                        <input type="text" name="nombre" id="editarNombre" class="form-control" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Categoría</label>
                                        <select name="categoria" id="editarCategoria" class="form-control" required>
                                            <option value="">Seleccionar categoría</option>
                                            <option value="Tecnología">Tecnología</option>
                                            <option value="Audio">Audio</option>
                                            <option value="Electrodomésticos">Electrodomésticos</option>
                                            <option value="Hogar">Hogar</option>
                                            <option value="Oficina">Oficina</option>
                                            <option value="Deportes">Deportes</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Descripción</label>
                                <textarea name="descripcion" id="editarDescripcion" class="form-control" rows="3" required></textarea>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Precio</label>
                                        <div class="input-group">
                                            <span class="input-group-text">$</span>
                                            <input type="number" step="0.01" name="precio" id="editarPrecio" class="form-control" required>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Stock</label>
                                        <input type="number" name="stock" id="editarStock" class="form-control" required>
                                    </div>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">URL de Imagen (opcional)</label>
                                <input type="url" name="imagen" id="editarImagen" class="form-control" placeholder="https://ejemplo.com/imagen.jpg">
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn btn-primary">Actualizar Producto</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
                                                           function cargarDatosEdicion(id, nombre, descripcion, precio, stock, categoria, imagen) {
                                                               document.getElementById('editarProductoId').value = id;
                                                               document.getElementById('editarNombre').value = nombre;
                                                               document.getElementById('editarDescripcion').value = descripcion;
                                                               document.getElementById('editarPrecio').value = precio;
                                                               document.getElementById('editarStock').value = stock;
                                                               document.getElementById('editarCategoria').value = categoria;
                                                               document.getElementById('editarImagen').value = imagen;
                                                           }
        </script>
    </body>
</html>
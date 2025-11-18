<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario, com.sistemaventas.model.Producto, java.util.List" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    // Si no es cliente, mostrar mensaje pero no redirigir
    if (!"CLIENTE".equals(usuario.getRol())) {
%>
<div class="container mt-4">
    <div class="alert alert-warning text-center">
        <h4><i class="bi bi-exclamation-triangle"></i> Acceso restringido</h4>
        <p>Esta sección es solo para clientes.</p>
        <a href="<%= request.getContextPath() %>/" class="btn btn-primary">Volver al Inicio</a>
    </div>
</div>
<%
        return;
    }
    
    // Obtener productos del request (enviados por el Servlet)
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    List<String> categorias = (List<String>) request.getAttribute("categorias");
    String categoriaSeleccionada = (String) request.getAttribute("categoriaSeleccionada");
    String terminoBusqueda = (String) request.getAttribute("terminoBusqueda");
    String ordenSeleccionado = (String) request.getAttribute("ordenSeleccionado");
    
    String mensaje = request.getParameter("mensaje");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Catálogo de Productos - SalesPro</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            .product-card {
                transition: transform 0.2s ease, box-shadow 0.2s ease;
                height: 100%;
            }
            .product-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            }
            .product-image {
                height: 200px;
                object-fit: cover;
            }
            .stock-badge {
                position: absolute;
                top: 10px;
                right: 10px;
            }
            .filter-section {
                background: #f8f9fa;
                border-radius: 10px;
                padding: 1.5rem;
            }
        </style>
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />

        <div class="container mt-4">
            <!-- Mensajes -->
            <% if (mensaje != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle me-2"></i><%= mensaje %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <% if (error != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle me-2"></i><%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <div class="row mb-4">
                <div class="col-md-8">
                    <h1><i class="bi bi-grid"></i> Catálogo de Productos</h1>
                    <p class="lead text-muted">Descubre nuestra amplia selección de productos</p>
                </div>
                <div class="col-md-4 text-end">
                    <div class="btn-group">
                        <!-- ENLACE CORREGIDO -->
                        <a href="${pageContext.request.contextPath}/carrito" class="btn btn-outline-primary position-relative">
                            <i class="bi bi-cart3"></i> Mi Carrito
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                <% 
                                    List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");
                                    int itemsCarrito = carrito != null ? carrito.size() : 0;
                                %>
                                <%= itemsCarrito %>
                            </span>
                        </a>
                        <a href="${pageContext.request.contextPath}/compra?action=historial" class="btn btn-outline-info">
                            <i class="bi bi-clock-history"></i> Historial
                        </a>
                    </div>
                </div>
            </div>

            <!-- Filtros y Búsqueda -->
            <div class="card mb-4">
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/catalogo" method="get" class="row g-3">
                        <div class="col-md-4">
                            <input type="text" class="form-control" name="busqueda" 
                                   placeholder="Buscar productos..." 
                                   value="<%= terminoBusqueda != null ? terminoBusqueda : "" %>">
                        </div>
                        <div class="col-md-3">
                            <select class="form-select" name="categoria">
                                <option value="">Todas las categorías</option>
                                <% if (categorias != null) { 
                                for (String categoria : categorias) { %>
                                <option value="<%= categoria %>" 
                                        <%= categoria.equals(categoriaSeleccionada) ? "selected" : "" %>>
                                    <%= categoria %>
                                </option>
                                <% } } %>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <select class="form-select" name="ordenar">
                                <option value="">Ordenar por...</option>
                                <option value="nombre_asc" <%= "nombre_asc".equals(ordenSeleccionado) ? "selected" : "" %>>Nombre A-Z</option>
                                <option value="nombre_desc" <%= "nombre_desc".equals(ordenSeleccionado) ? "selected" : "" %>>Nombre Z-A</option>
                                <option value="precio_asc" <%= "precio_asc".equals(ordenSeleccionado) ? "selected" : "" %>>Precio: menor a mayor</option>
                                <option value="precio_desc" <%= "precio_desc".equals(ordenSeleccionado) ? "selected" : "" %>>Precio: mayor a menor</option>
                                <option value="stock_desc" <%= "stock_desc".equals(ordenSeleccionado) ? "selected" : "" %>>Más stock primero</option>
                            </select>
                        </div>
                        <div class="col-md-2">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="bi bi-funnel"></i> Filtrar
                            </button>
                        </div>
                    </form>

                    <% if (terminoBusqueda != null || categoriaSeleccionada != null) { %>
                    <div class="mt-3">
                        <a href="${pageContext.request.contextPath}/catalogo" class="btn btn-outline-secondary btn-sm">
                            <i class="bi bi-x-circle"></i> Limpiar filtros
                        </a>
                        <% if (terminoBusqueda != null) { %>
                        <span class="badge bg-info">Búsqueda: <%= terminoBusqueda %></span>
                        <% } %>
                        <% if (categoriaSeleccionada != null) { %>
                        <span class="badge bg-info">Categoría: <%= categoriaSeleccionada %></span>
                        <% } %>
                    </div>
                    <% } %>
                </div>
            </div>

            <!-- Lista de Productos -->
            <div class="row">
                <% if (productos == null || productos.isEmpty()) { %>
                <div class="col-12">
                    <div class="alert alert-info text-center">
                        <h4><i class="bi bi-search"></i> No se encontraron productos</h4>
                        <p>Intenta con otros términos de búsqueda o categorías.</p>
                        <a href="${pageContext.request.contextPath}/catalogo" class="btn btn-primary">Ver todos los productos</a>
                    </div>
                </div>
                <% } else { %>
                <% for (Producto producto : productos) { %>
                <div class="col-md-4 col-lg-3 mb-4">
                    <div class="card product-card h-100">
                        <div class="position-relative">
                            <img src="<%= producto.getImagen() != null ? producto.getImagen() : "../images/default-product.jpg" %>" 
                                 class="card-img-top product-image" alt="<%= producto.getNombre() %>"
                                 onerror="this.src='../images/default-product.jpg'">
                            <span class="stock-badge badge <%= producto.getStock() > 0 ? "bg-success" : "bg-danger" %>">
                                <%= producto.getStock() > 0 ? "En stock" : "Agotado" %>
                            </span>
                        </div>
                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title"><%= producto.getNombre() %></h5>
                            <p class="card-text text-muted flex-grow-1">
                                <%= producto.getDescripcion() != null && producto.getDescripcion().length() > 100 ? 
                                    producto.getDescripcion().substring(0, 100) + "..." : producto.getDescripcion() %>
                            </p>
                            <div class="mt-auto">
                                <div class="d-flex justify-content-between align-items-center mb-2">
                                    <strong class="text-primary">S/. <%= String.format("%.2f", producto.getPrecio()) %></strong>
                                    <small class="text-muted">Stock: <%= producto.getStock() %></small>
                                </div>
                                <div class="d-flex justify-content-between align-items-center">
                                    <small class="text-muted badge bg-secondary"><%= producto.getCategoria() %></small>
                                    <% if (producto.getStock() > 0) { %>
                                    <form action="${pageContext.request.contextPath}/carrito" method="post">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productoId" value="<%= producto.getId() %>">
                                        <input type="hidden" name="cantidad" value="1">
                                        <input type="hidden" name="returnTo" value="catalogo">
                                        <button type="submit" class="btn btn-primary">Agregar al Carrito</button>
                                    </form>
                                    <% } else { %>
                                    <button class="btn btn-outline-secondary btn-sm" disabled>
                                        <i class="bi bi-x-circle"></i> Agotado
                                    </button>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <% } %>
                <% } %>
            </div>

            <!-- Información de resultados -->
            <% if (productos != null && !productos.isEmpty()) { %>
            <div class="row mt-4">
                <div class="col-12">
                    <p class="text-muted text-center">
                        Mostrando <strong><%= productos.size() %></strong> producto(s)
                    </p>
                </div>
            </div>
            <% } %>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario, com.sistemaventas.model.Producto, java.util.List, java.math.BigDecimal" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    // Si no es cliente, mostrar mensaje pero no redirigir
    if (!"CLIENTE".equals(usuario.getRol())) {
%>
<div class="alert alert-warning text-center mt-4">
    <h4><i class="bi bi-exclamation-triangle"></i> Acceso restringido</h4>
    <p>Esta sección es solo para clientes.</p>
    <a href="<%= request.getContextPath() %>/" class="btn btn-primary">Volver al Inicio</a>
</div>
<%
        return;
    }
    
    // Obtener carrito de la sesión
    List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");
    
    // Calcular totales (VARIABLES FALTANTES)
    int totalItems = 0;
    double total = 0.0;
    
    if (carrito != null && !carrito.isEmpty()) {
        for (Producto producto : carrito) {
            totalItems += producto.getCantidad();
            total += producto.getPrecio().doubleValue() * producto.getCantidad();
        }
    }
    
    // Obtener mensajes
    String mensaje = request.getParameter("mensaje");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Carrito de Compras - SalesPro</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            .cart-item {
                transition: all 0.3s ease;
                border-left: 4px solid #007bff;
            }
            .cart-item:hover {
                background-color: #f8f9fa;
            }
            .quantity-input {
                width: 80px;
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

            <div class="row">
                <div class="col-md-8">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h2><i class="bi bi-cart3"></i> Mi Carrito</h2>
                        <% if (carrito != null && !carrito.isEmpty()) { %>
                        <a href="${pageContext.request.contextPath}/carrito?action=clear" 
                           class="btn btn-outline-danger btn-sm"
                           onclick="return confirm('¿Estás seguro de vaciar el carrito?')">
                            <i class="bi bi-trash"></i> Vaciar Carrito
                        </a>
                        <% } %>
                    </div>

                    <% if (carrito == null || carrito.isEmpty()) { %>
                    <div class="alert alert-info text-center py-5">
                        <i class="bi bi-cart-x display-1 text-muted mb-3"></i>
                        <h3>Tu carrito está vacío</h3>
                        <p class="lead">¡Descubre nuestros productos y agrega algunos items!</p>
                        <a href="${pageContext.request.contextPath}/catalogo" class="btn btn-primary btn-lg">
                            <i class="bi bi-grid"></i> Ir al Catálogo
                        </a>
                    </div>
                    <% } else { %>
                    <div class="card">
                        <div class="card-body">
                            <% for (Producto producto : carrito) { 
                                double subtotal = producto.getPrecio().doubleValue() * producto.getCantidad();
                            %>
                            <div class="row align-items-center mb-3 pb-3 border-bottom cart-item">
                                <div class="col-md-2">
                                    <img src="<%= producto.getImagen() != null ? producto.getImagen() : "../images/default-product.jpg" %>" 
                                         class="img-fluid rounded" alt="<%= producto.getNombre() %>"
                                         onerror="this.src='../images/default-product.jpg'">
                                </div>
                                <div class="col-md-4">
                                    <h5 class="mb-1"><%= producto.getNombre() %></h5>
                                    <p class="text-muted mb-0 small"><%= producto.getDescripcion() %></p>
                                    <span class="badge bg-secondary"><%= producto.getCategoria() %></span>
                                </div>
                                <div class="col-md-2">
                                    <strong class="text-primary">S/. <%= String.format("%.2f", producto.getPrecio()) %></strong>
                                </div>
                                <div class="col-md-2">
                                    <div class="input-group input-group-sm">
                                        <input type="number" class="form-control quantity-input" 
                                               value="<%= producto.getCantidad() %>" min="1" max="<%= producto.getStock() %>"
                                               id="cantidad-<%= producto.getId() %>">
                                        <button class="btn btn-outline-primary" type="button"
                                                onclick="actualizarCantidad(<%= producto.getId() %>)">
                                            <i class="bi bi-arrow-clockwise"></i>
                                        </button>
                                    </div>
                                    <small class="text-muted">Stock: <%= producto.getStock() %></small>
                                </div>
                                <div class="col-md-2">
                                    <strong class="text-success">S/. <%= String.format("%.2f", subtotal) %></strong>
                                    <br>
                                    <button class="btn btn-outline-danger btn-sm mt-1" 
                                            onclick="eliminarDelCarrito(<%= producto.getId() %>)">
                                        <i class="bi bi-trash"></i> Eliminar
                                    </button>
                                </div>
                            </div>
                            <% } %>
                        </div>
                    </div>
                    <% } %>
                </div>

                <!-- Resumen del Pedido -->
                <div class="col-md-4">
                    <div class="card sticky-top" style="top: 20px;">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0"><i class="bi bi-receipt"></i> Resumen del Pedido</h5>
                        </div>
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Productos (<%= totalItems %>):</span>
                                <span>S/. <%= String.format("%.2f", total) %></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Envío:</span>
                                <span>S/. 0.00</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Descuento:</span>
                                <span>S/. 0.00</span>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between mb-4">
                                <strong class="h5">Total:</strong>
                                <strong class="h5 text-primary">S/. <%= String.format("%.2f", total) %></strong>
                            </div>

                            <% if (carrito != null && !carrito.isEmpty()) { %>
                            <a href="${pageContext.request.contextPath}/checkout" class="btn btn-success w-100 mb-2 btn-lg">
                                <i class="bi bi-credit-card"></i> Proceder al Pago
                            </a>
                            <% } %>

                            <a href="${pageContext.request.contextPath}/catalogo" class="btn btn-outline-primary w-100">
                                <i class="bi bi-arrow-left"></i> Seguir Comprando
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                                                function actualizarCantidad(productoId) {
                                                    const nuevaCantidad = document.getElementById('cantidad-' + productoId).value;
                                                    if (nuevaCantidad < 1) {
                                                        alert('La cantidad debe ser al menos 1');
                                                        return;
                                                    }
                                                    window.location.href = '${pageContext.request.contextPath}/carrito?action=update&productoId=' + productoId + '&cantidad=' + nuevaCantidad;
                                                }

                                                function eliminarDelCarrito(productoId) {
                                                    if (confirm('¿Estás seguro de eliminar este producto del carrito?')) {
                                                        window.location.href = '${pageContext.request.contextPath}/carrito?action=remove&productoId=' + productoId;
                                                    }
                                                }
        </script>
    </body>
</html>
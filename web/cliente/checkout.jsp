<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario, com.sistemaventas.model.Producto, java.util.List, java.math.BigDecimal" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"CLIENTE".equals(usuario.getRol())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");
    if (carrito == null || carrito.isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/cliente/carrito.jsp");
        return;
    }
    
    double total = 0.0;
    for (Producto p : carrito) {
        total += p.getPrecio().doubleValue() * p.getCantidad();
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Checkout - SalesPro</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />

        <div class="container mt-4">
            <div class="row">
                <div class="col-md-8">
                    <h2><i class="bi bi-credit-card"></i> Finalizar Compra</h2>
                    <p class="text-muted">Completa tu información de pago</p>

                    <!-- Información de Envío -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="bi bi-truck"></i> Información de Envío</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Nombre completo *</label>
                                        <input type="text" class="form-control" value="<%= usuario.getNombreCompleto() != null ? usuario.getNombreCompleto() : "" %>" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label">Teléfono *</label>
                                        <input type="tel" class="form-control" value="<%= usuario.getTelefono() != null ? usuario.getTelefono() : "" %>" required>
                                    </div>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Dirección de envío *</label>
                                <textarea class="form-control" rows="3" required><%= usuario.getDireccion() != null ? usuario.getDireccion() : "" %></textarea>
                            </div>
                        </div>
                    </div>

                    <!-- Método de Pago -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="bi bi-credit-card-2-front"></i> Método de Pago</h5>
                        </div>
                        <div class="card-body">
                            <div class="mb-3">
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="metodoPago" id="tarjeta" checked>
                                    <label class="form-check-label" for="tarjeta">
                                        <i class="bi bi-credit-card"></i> Tarjeta de Crédito/Débito
                                    </label>
                                </div>
                            </div>

                            <div id="tarjetaInfo">
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label class="form-label">Número de tarjeta *</label>
                                            <input type="text" class="form-control" placeholder="1234 5678 9012 3456" maxlength="19" required>
                                        </div>
                                    </div>
                                    <div class="col-md-3">
                                        <div class="mb-3">
                                            <label class="form-label">Fecha exp. *</label>
                                            <input type="text" class="form-control" placeholder="MM/AA" maxlength="5" required>
                                        </div>
                                    </div>
                                    <div class="col-md-3">
                                        <div class="mb-3">
                                            <label class="form-label">CVV *</label>
                                            <input type="text" class="form-control" placeholder="123" maxlength="3" required>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label class="form-label">Nombre en la tarjeta *</label>
                                            <input type="text" class="form-control" required>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Resumen del Pedido -->
                <div class="col-md-4">
                    <div class="card sticky-top" style="top: 20px;">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0"><i class="bi bi-receipt"></i> Resumen del Pedido</h5>
                        </div>
                        <div class="card-body">
                            <% for (Producto producto : carrito) { %>
                            <div class="d-flex justify-content-between mb-2">
                                <div>
                                    <small><%= producto.getNombre() %> x<%= producto.getCantidad() %></small>
                                </div>
                                <small>S/. <%= String.format("%.2f", producto.getPrecio().doubleValue() * producto.getCantidad()) %></small>
                            </div>
                            <% } %>

                            <hr>
                            <div class="d-flex justify-content-between mb-3">
                                <strong>Total:</strong>
                                <strong class="h5 text-success">S/. <%= String.format("%.2f", total) %></strong>
                            </div>

                            <form action="${pageContext.request.contextPath}/compra" method="post">
                                <input type="hidden" name="action" value="checkout">
                                <button type="submit" class="btn btn-success w-100 btn-lg">
                                    <i class="bi bi-check-circle"></i> Confirmar Compra
                                </button>
                            </form>

                            <a href="${pageContext.request.contextPath}/cliente/carrito.jsp" class="btn btn-outline-secondary w-100 mt-2">
                                <i class="bi bi-arrow-left"></i> Volver al Carrito
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario, com.sistemaventas.model.Venta, com.sistemaventas.model.DetalleVenta" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"CLIENTE".equals(usuario.getRol())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    Venta venta = (Venta) request.getAttribute("venta");
    if (venta == null) {
        response.sendRedirect(request.getContextPath() + "/cliente/historial-compras.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Detalle de Compra - SalesPro</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />

        <div class="container mt-4">
            <div class="row mb-4">
                <div class="col-md-8">
                    <h1><i class="bi bi-receipt"></i> Detalle de Compra</h1>
                    <p class="lead text-muted">Orden #<%= venta.getId() %></p>
                </div>
                <div class="col-md-4 text-end">
                    <a href="historial-compras.jsp" class="btn btn-outline-primary">
                        <i class="bi bi-arrow-left"></i> Volver al Historial
                    </a>
                </div>
            </div>

            <div class="row">
                <!-- Información de la venta -->
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0"><i class="bi bi-info-circle"></i> Información de la Compra</h5>
                        </div>
                        <div class="card-body">
                            <p><strong>Número de Orden:</strong> #<%= venta.getId() %></p>
                            <p><strong>Fecha:</strong> <%= venta.getFechaVenta().toLocalDate().toString() %></p>
                            <p><strong>Hora:</strong> <%= venta.getFechaVenta().toLocalTime().toString() %></p>
                            <p><strong>Estado:</strong> 
                                <span class="badge 
                                      <%= "ENTREGADO".equals(venta.getEstado()) ? "bg-success" : 
                                          "PENDIENTE".equals(venta.getEstado()) ? "bg-warning" : 
                                          "CANCELADO".equals(venta.getEstado()) ? "bg-danger" : "bg-secondary" %>">
                                    <%= venta.getEstado() %>
                                </span>
                            </p>
                            <p><strong>Vendedor:</strong> <%= venta.getVendedor().getNombreCompleto() %></p>
                        </div>
                    </div>
                </div>

                <!-- Resumen de pago -->
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <div class="card-header bg-success text-white">
                            <h5 class="mb-0"><i class="bi bi-credit-card"></i> Resumen de Pago</h5>
                        </div>
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Subtotal:</span>
                                <span>S/. <%= String.format("%.2f", venta.getTotal()) %></span>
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
                            <div class="d-flex justify-content-between">
                                <strong>Total:</strong>
                                <strong class="h5 text-success">S/. <%= String.format("%.2f", venta.getTotal()) %></strong>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Acciones -->
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <div class="card-header bg-info text-white">
                            <h5 class="mb-0"><i class="bi bi-lightning"></i> Acciones</h5>
                        </div>
                        <div class="card-body">
                            <button class="btn btn-outline-primary w-100 mb-2">
                                <i class="bi bi-printer"></i> Imprimir Recibo
                            </button>
                            <% if ("PENDIENTE".equals(venta.getEstado())) { %>
                            <button class="btn btn-outline-warning w-100 mb-2">
                                <i class="bi bi-clock"></i> Seguir Pedido
                            </button>
                            <% } %>
                            <button class="btn btn-outline-success w-100">
                                <i class="bi bi-cart-plus"></i> Volver a Comprar
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Detalles de productos -->
            <div class="card">
                <div class="card-header bg-secondary text-white">
                    <h5 class="mb-0"><i class="bi bi-box-seam"></i> Productos Comprados</h5>
                </div>
                <div class="card-body">
                    <% if (venta.getDetalles() != null && !venta.getDetalles().isEmpty()) { %>
                    <div class="table-responsive">
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>Producto</th>
                                    <th>Precio Unitario</th>
                                    <th>Cantidad</th>
                                    <th>Subtotal</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (DetalleVenta detalle : venta.getDetalles()) { %>
                                <tr>
                                    <td>
                                        <strong><%= detalle.getProducto().getNombre() %></strong>
                                        <br>
                                        <small class="text-muted"><%= detalle.getProducto().getDescripcion() %></small>
                                    </td>
                                    <td>S/. <%= String.format("%.2f", detalle.getPrecioUnitario()) %></td>
                                    <td><%= detalle.getCantidad() %></td>
                                    <td><strong>S/. <%= String.format("%.2f", detalle.getSubtotal()) %></strong></td>
                                </tr>
                                <% } %>
                            </tbody>
                            <tfoot>
                                <tr class="table-primary">
                                    <td colspan="3" class="text-end"><strong>Total:</strong></td>
                                    <td><strong>S/. <%= String.format("%.2f", venta.getTotal()) %></strong></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                    <% } else { %>
                    <p class="text-muted text-center">No hay detalles disponibles para esta compra.</p>
                    <% } %>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
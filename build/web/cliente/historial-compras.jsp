<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario, com.sistemaventas.model.Venta, java.util.List" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"CLIENTE".equals(usuario.getRol())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    List<Venta> compras = (List<Venta>) request.getAttribute("compras");
    if (compras == null) {
        compras = java.util.Collections.emptyList();
    }
    
    String mensaje = request.getParameter("mensaje");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Mi Historial de Compras - SalesPro</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            .order-card {
                transition: all 0.3s ease;
                border-left: 4px solid #007bff;
            }
            .order-card:hover {
                transform: translateX(5px);
                box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            }
            .status-badge {
                font-size: 0.8em;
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
                    <h1><i class="bi bi-clock-history"></i> Mi Historial de Compras</h1>
                    <p class="lead text-muted">Revisa todas tus compras realizadas</p>
                </div>
                <div class="col-md-4 text-end">
                    <!-- ENLACE CORREGIDO -->
                    <a href="${pageContext.request.contextPath}/catalogo" class="btn btn-outline-primary">
                        <i class="bi bi-arrow-left"></i> Volver al Catálogo
                    </a>
                </div>
            </div>

            <!-- Estadísticas rápidas -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card bg-primary text-white">
                        <div class="card-body text-center">
                            <h4 class="mb-0"><%= compras.size() %></h4>
                            <small>Total Compras</small>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-success text-white">
                        <div class="card-body text-center">
                            <h4 class="mb-0">
                                <% 
                                    long entregadas = compras.stream().filter(v -> "ENTREGADO".equals(v.getEstado())).count();
                                %>
                                <%= entregadas %>
                            </h4>
                            <small>Entregadas</small>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-warning text-white">
                        <div class="card-body text-center">
                            <h4 class="mb-0">
                                <% 
                                    long pendientes = compras.stream().filter(v -> "PENDIENTE".equals(v.getEstado())).count();
                                %>
                                <%= pendientes %>
                            </h4>
                            <small>Pendientes</small>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-info text-white">
                        <div class="card-body text-center">
                            <h4 class="mb-0">
                                S/. <% 
                                    double totalGastado = compras.stream().mapToDouble(v -> v.getTotal().doubleValue()).sum();
                                %><%= String.format("%.2f", totalGastado) %>
                            </h4>
                            <small>Total Gastado</small>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Lista de Compras -->
            <% if (compras.isEmpty()) { %>
            <div class="alert alert-info text-center py-5">
                <i class="bi bi-inbox display-1 text-muted mb-3"></i>
                <h4>No tienes compras registradas</h4>
                <p class="lead">¡Realiza tu primera compra en nuestro catálogo!</p>
                <!-- ENLACE CORREGIDO -->
                <a href="${pageContext.request.contextPath}/catalogo" class="btn btn-primary btn-lg">Ir al Catálogo</a>
            </div>
            <% } else { %>
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0"><i class="bi bi-list-ul"></i> Todas mis compras</h5>
                </div>
                <div class="card-body">
                    <% for (Venta venta : compras) { %>
                    <div class="card order-card mb-3">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col-md-3">
                                    <h6 class="mb-1">Orden #<%= venta.getId() %></h6>
                                    <small class="text-muted">
                                        <i class="bi bi-calendar"></i> 
                                        <%= venta.getFechaVenta() != null ? 
                                            venta.getFechaVenta().toLocalDate().toString() : "Fecha no disponible" %>
                                    </small>
                                </div>
                                <div class="col-md-2">
                                    <strong class="text-success">S/. <%= String.format("%.2f", venta.getTotal()) %></strong>
                                </div>
                                <div class="col-md-2">
                                    <span class="badge 
                                          <%= "ENTREGADO".equals(venta.getEstado()) ? "bg-success" : 
                                              "PENDIENTE".equals(venta.getEstado()) ? "bg-warning" : 
                                              "CANCELADO".equals(venta.getEstado()) ? "bg-danger" : "bg-secondary" %> 
                                          status-badge">
                                        <%= venta.getEstado() %>
                                    </span>
                                </div>
                                <div class="col-md-3">
                                    <small class="text-muted">
                                        <i class="bi bi-person"></i> Vendedor: <%= venta.getVendedor().getNombreCompleto() %>
                                    </small>
                                </div>
                                <div class="col-md-2 text-end">
                                    <a href="${pageContext.request.contextPath}/compra?action=detalle&id=<%= venta.getId() %>" 
                                       class="btn btn-outline-primary btn-sm">
                                        <i class="bi bi-eye"></i> Ver Detalle
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
            </div>
            <% } %>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
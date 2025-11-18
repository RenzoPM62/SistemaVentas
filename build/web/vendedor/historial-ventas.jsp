<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%@ page import="com.sistemaventas.model.Venta" %>
<%@ page import="java.util.List" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENDEDOR".equals(usuario.getRol())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    List<Venta> ventas = (List<Venta>) request.getAttribute("ventas");
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Historial de Ventas - Tech. ServNet</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            .modern-card {
                background: white;
                border-radius: 12px;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
                border: 1px solid #e5e7eb;
            }

            .page-header {
                background: linear-gradient(135deg, #8b5cf6 0%, #7c3aed 100%);
                color: white;
                padding: 2rem 0;
                margin-bottom: 2rem;
                border-radius: 0 0 15px 15px;
            }

            .table-modern th {
                background: linear-gradient(135deg, #8b5cf6, #7c3aed);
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

            .venta-completada {
                border-left: 4px solid #10b981;
            }

            .venta-pendiente {
                border-left: 4px solid #f59e0b;
            }

            .venta-cancelada {
                border-left: 4px solid #ef4444;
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
                                <i class="bi bi-clock-history me-2"></i>Historial de Ventas
                            </h1>
                            <p class="lead mb-0 opacity-75">Consulta todas tus ventas realizadas</p>
                        </div>
                        <div class="col-auto">
                            <a href="<%= contextPath %>/ventas" class="btn btn-light btn-lg">
                                <i class="bi bi-cart-plus me-2"></i>Nueva Venta
                            </a>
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

                <!-- Estadísticas rápidas -->
                <div class="row mb-4">
                    <div class="col-md-3">
                        <div class="modern-card text-center p-3">
                            <h3 class="text-primary fw-bold"><%= ventas != null ? ventas.size() : 0 %></h3>
                            <p class="text-muted mb-0">Total Ventas</p>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="modern-card text-center p-3">
                            <h3 class="text-success fw-bold">
                                $<%= ventas != null ? ventas.stream().mapToDouble(v -> v.getTotal().doubleValue()).sum() : 0 %>
                            </h3>
                            <p class="text-muted mb-0">Ingresos Totales</p>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="modern-card text-center p-3">
                            <h3 class="text-warning fw-bold">
                                <%= ventas != null ? ventas.stream().filter(v -> "COMPLETADA".equals(v.getEstado())).count() : 0 %>
                            </h3>
                            <p class="text-muted mb-0">Ventas Completadas</p>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="modern-card text-center p-3">
                            <h3 class="text-info fw-bold">
                                <%= ventas != null ? ventas.stream().map(v -> v.getCliente()).distinct().count() : 0 %>
                            </h3>
                            <p class="text-muted mb-0">Clientes Atendidos</p>
                        </div>
                    </div>
                </div>

                <div class="modern-card">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-modern table-hover">
                                <thead>
                                    <tr>
                                        <th>ID Venta</th>
                                        <th>Cliente</th>
                                        <th>Fecha</th>
                                        <th>Total</th>
                                        <th>Estado</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if (ventas != null && !ventas.isEmpty()) { 
                                        for (Venta venta : ventas) { 
                                            String estadoClass = "";
                                            String estadoBadge = "";
                                            switch (venta.getEstado()) {
                                                case "COMPLETADA":
                                                    estadoClass = "venta-completada";
                                                    estadoBadge = "bg-success";
                                                    break;
                                                case "PENDIENTE":
                                                    estadoClass = "venta-pendiente";
                                                    estadoBadge = "bg-warning";
                                                    break;
                                                case "CANCELADA":
                                                    estadoClass = "venta-cancelada";
                                                    estadoBadge = "bg-danger";
                                                    break;
                                            }
                                    %>
                                    <tr class="<%= estadoClass %>">
                                        <td>
                                            <strong>#<%= venta.getId() %></strong>
                                        </td>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <div class="bg-primary bg-opacity-10 rounded p-2 me-3">
                                                    <i class="bi bi-person text-primary"></i>
                                                </div>
                                                <div>
                                                    <div class="fw-medium"><%= venta.getCliente().getNombreCompleto() %></div>
                                                    <small class="text-muted"><%= venta.getCliente().getEmail() %></small>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="fw-medium"><%= venta.getFechaVenta().toLocalDate().toString() %></div>
                                            <small class="text-muted"><%= venta.getFechaVenta().toLocalTime().toString() %></small>
                                        </td>
                                        <td>
                                            <span class="fw-bold text-success">$<%= venta.getTotal() %></span>
                                        </td>
                                        <td>
                                            <span class="badge <%= estadoBadge %>">
                                                <%= venta.getEstado() %>
                                            </span>
                                        </td>
                                        <td>
                                            <div class="btn-group btn-group-sm">
                                                <a href="<%= contextPath %>/ventas?action=detalle&id=<%= venta.getId() %>" 
                                                   class="btn btn-outline-primary">
                                                    <i class="bi bi-eye"></i> Ver
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                    <% } 
                                } else { %>
                                    <tr>
                                        <td colspan="6" class="text-center py-4">
                                            <i class="bi bi-receipt display-1 text-muted"></i>
                                            <h5 class="text-muted mt-3">No hay ventas registradas</h5>
                                            <p class="text-muted">Comienza registrando tu primera venta en el sistema.</p>
                                            <a href="<%= contextPath %>/ventas" class="btn btn-primary">
                                                <i class="bi bi-cart-plus me-2"></i>Registrar Primera Venta
                                            </a>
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

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
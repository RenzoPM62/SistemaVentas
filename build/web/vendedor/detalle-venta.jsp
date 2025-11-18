<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%@ page import="com.sistemaventas.model.Venta" %>
<%@ page import="com.sistemaventas.model.DetalleVenta" %>
<%@ page import="java.util.List" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENDEDOR".equals(usuario.getRol())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    Venta venta = (Venta) request.getAttribute("venta");
    if (venta == null) {
        response.sendRedirect("ventas?action=historial&error=Venta no encontrada");
        return;
    }
    
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Detalle de Venta - Tech. ServNet</title>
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
                background: linear-gradient(135deg, #10b981 0%, #059669 100%);
                color: white;
                padding: 2rem 0;
                margin-bottom: 2rem;
                border-radius: 0 0 15px 15px;
            }

            .invoice-header {
                border-bottom: 2px solid #e5e7eb;
                padding-bottom: 1rem;
                margin-bottom: 2rem;
            }

            .total-box {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border-radius: 12px;
                padding: 1.5rem;
                text-align: center;
            }
        </style>
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />

        <div class="container-fluid">
            <!-- Header de la página -->
            <div class="page-header">
                <div class="container">
                    <div class="row align-items-center">
                        <div class="col">
                            <h1 class="display-6 fw-bold mb-2">
                                <i class="bi bi-receipt me-2"></i>Detalle de Venta
                            </h1>
                            <p class="lead mb-0 opacity-75">Información completa de la venta #<%= venta.getId() %></p>
                        </div>
                        <div class="col-auto">
                            <a href="<%= contextPath %>/ventas?action=historial" class="btn btn-light">
                                <i class="bi bi-arrow-left me-2"></i>Volver al Historial
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <div class="container">
                <div class="modern-card">
                    <div class="card-body">
                        <!-- Encabezado de factura -->
                        <div class="invoice-header">
                            <div class="row">
                                <div class="col-md-6">
                                    <h4 class="fw-bold text-primary">Tech. ServNet System</h4>
                                    <p class="text-muted mb-0">Sistema de Gestión de Ventas</p>
                                    <p class="text-muted mb-0">Factura #<%= venta.getId() %></p>
                                </div>
                                <div class="col-md-6 text-end">
                                    <h6 class="fw-bold">Fecha de Venta</h6>
                                    <p class="mb-0"><%= venta.getFechaVenta().toLocalDate().toString() %></p>
                                    <p class="text-muted"><%= venta.getFechaVenta().toLocalTime().toString() %></p>
                                </div>
                            </div>
                        </div>

                        <!-- Información de cliente y vendedor -->
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <h6 class="fw-bold text-primary">
                                    <i class="bi bi-person me-2"></i>Información del Cliente
                                </h6>
                                <div class="bg-light rounded p-3">
                                    <p class="mb-1 fw-medium"><%= venta.getCliente().getNombreCompleto() %></p>
                                    <p class="mb-1 text-muted"><%= venta.getCliente().getEmail() %></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <h6 class="fw-bold text-primary">
                                    <i class="bi bi-person-badge me-2"></i>Información del Vendedor
                                </h6>
                                <div class="bg-light rounded p-3">
                                    <p class="mb-1 fw-medium"><%= venta.getVendedor().getNombreCompleto() %></p>
                                    <p class="mb-1 text-muted"><%= usuario.getEmail() %></p>
                                </div>
                            </div>
                        </div>

                        <!-- Detalles de productos -->
                        <h6 class="fw-bold text-primary mb-3">
                            <i class="bi bi-box-seam me-2"></i>Productos Vendidos
                        </h6>

                        <div class="table-responsive">
                            <table class="table table-bordered">
                                <thead class="table-light">
                                    <tr>
                                        <th>Producto</th>
                                        <th class="text-center">Cantidad</th>
                                        <th class="text-end">Precio Unitario</th>
                                        <th class="text-end">Subtotal</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (DetalleVenta detalle : venta.getDetalles()) { %>
                                    <tr>
                                        <td>
                                            <div class="fw-medium"><%= detalle.getProducto().getNombre() %></div>
                                            <small class="text-muted"><%= detalle.getProducto().getDescripcion() %></small>
                                        </td>
                                        <td class="text-center"><%= detalle.getCantidad() %></td>
                                        <td class="text-end">$<%= detalle.getPrecioUnitario() %></td>
                                        <td class="text-end fw-bold">$<%= detalle.getSubtotal() %></td>
                                    </tr>
                                    <% } %>
                                </tbody>
                                <tfoot>
                                    <tr>
                                        <td colspan="3" class="text-end fw-bold">Total:</td>
                                        <td class="text-end fw-bold text-success">$<%= venta.getTotal() %></td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>

                        <!-- Estado de la venta -->
                        <div class="row mt-4">
                            <div class="col-md-8">
                                <div class="bg-light rounded p-3">
                                    <h6 class="fw-bold mb-2">Estado de la Venta</h6>
                                    <span class="badge 
                                          <% switch(venta.getEstado()) {
                                        case "COMPLETADA": %>bg-success<%
                                              break;
                                          case "PENDIENTE": %>bg-warning<%
                                              break;
                                          case "CANCELADA": %>bg-danger<%
                                              break;
                                      } %> fs-6">
                                        <%= venta.getEstado() %>
                                    </span>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="total-box">
                                    <h6 class="mb-2">Total de la Venta</h6>
                                    <h2 class="fw-bold">$<%= venta.getTotal() %></h2>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
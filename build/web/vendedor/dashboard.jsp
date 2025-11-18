<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENDEDOR".equals(usuario.getRol())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Dashboard Vendedor - Tech. ServNet</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            .dashboard-header {
                background: linear-gradient(135deg, #f59e0b, #d97706);
                color: white;
                border-radius: 15px;
                padding: 2rem;
                margin-bottom: 2rem;
            }

            .stat-card {
                background: white;
                border-radius: 12px;
                padding: 1.5rem;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
                border: 1px solid #e5e7eb;
                transition: all 0.3s ease;
                height: 100%;
            }

            .stat-card:hover {
                transform: translateY(-5px);
            }

            .feature-card {
                background: white;
                border-radius: 12px;
                padding: 1.5rem;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
                border: 1px solid #e5e7eb;
                transition: all 0.3s ease;
                height: 100%;
                text-align: center;
            }

            .feature-card:hover {
                transform: translateY(-3px);
            }

            .feature-icon {
                width: 80px;
                height: 80px;
                border-radius: 20px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 2rem;
                margin: 0 auto 1rem;
                background: linear-gradient(135deg, #f59e0b, #d97706);
                color: white;
            }
        </style>
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />

        <div class="container-fluid py-4">
            <!-- Header del Dashboard -->
            <div class="dashboard-header">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h1 class="display-5 fw-bold mb-2">Panel de Vendedor</h1>
                        <p class="lead mb-0 opacity-75">Bienvenido <%= usuario.getNombreCompleto() %></p>
                    </div>
                    <div class="col-md-4 text-end">
                        <div class="bg-white bg-opacity-20 rounded-pill px-3 py-2 d-inline-block">
                            <i class="bi bi-graph-up me-2"></i>
                            <span>Vendedor del Mes</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Estadísticas principales -->
            <div class="row g-4 mb-5">
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card">
                        <div class="stat-icon bg-primary bg-opacity-10 text-primary">
                            <i class="bi bi-cart-check"></i>
                        </div>
                        <div class="stat-number text-dark">24</div>
                        <div class="stat-title">Ventas del Mes</div>
                        <div class="text-success small mt-2">
                            <i class="bi bi-arrow-up"></i> 15% vs mes anterior
                        </div>
                    </div>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card">
                        <div class="stat-icon bg-success bg-opacity-10 text-success">
                            <i class="bi bi-currency-dollar"></i>
                        </div>
                        <div class="stat-number text-dark">$8,450</div>
                        <div class="stat-title">Ingresos Mensuales</div>
                        <div class="text-success small mt-2">
                            <i class="bi bi-arrow-up"></i> 22% vs mes anterior
                        </div>
                    </div>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card">
                        <div class="stat-icon bg-warning bg-opacity-10 text-warning">
                            <i class="bi bi-people"></i>
                        </div>
                        <div class="stat-number text-dark">18</div>
                        <div class="stat-title">Clientes Atendidos</div>
                        <div class="text-success small mt-2">
                            <i class="bi bi-arrow-up"></i> 8% vs mes anterior
                        </div>
                    </div>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card">
                        <div class="stat-icon bg-info bg-opacity-10 text-info">
                            <i class="bi bi-box-seam"></i>
                        </div>
                        <div class="stat-number text-dark">42</div>
                        <div class="stat-title">Productos Vendidos</div>
                        <div class="text-success small mt-2">
                            <i class="bi bi-arrow-up"></i> 12% vs mes anterior
                        </div>
                    </div>
                </div>
            </div>

            <!-- Acciones principales -->
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-cart-plus"></i>
                        </div>
                        <h5 class="fw-bold">Registrar Venta</h5>
                        <p class="text-muted mb-3">Registra una nueva venta en el sistema</p>
                        <a href="<%= contextPath %>/ventas" class="btn btn-warning text-white w-100">
                            Nueva Venta
                        </a>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-clock-history"></i>
                        </div>
                        <h5 class="fw-bold">Historial de Ventas</h5>
                        <p class="text-muted mb-3">Consulta todas tus ventas realizadas</p>
                        <a href="<%= contextPath %>/ventas?action=historial" class="btn btn-primary w-100">
                            Ver Historial
                        </a>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-box-seam"></i>
                        </div>
                        <h5 class="fw-bold">Productos</h5>
                        <p class="text-muted mb-3">Consulta el catálogo de productos</p>
                        <a href="<%= contextPath %>/productos" class="btn btn-success w-100">
                            Ver Productos
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
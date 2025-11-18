<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard Admin - Tech. ServNet</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary: #6366f1;
                --primary-dark: #4f46e5;
                --secondary: #8b5cf6;
                --success: #10b981;
                --warning: #f59e0b;
                --danger: #ef4444;
                --dark: #1f2937;
                --light: #f8fafc;
                --gray: #6b7280;
            }

            body {
                font-family: 'Inter', sans-serif;
                background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
                min-height: 100vh;
            }

            .dashboard-header {
                background: linear-gradient(135deg, var(--primary), var(--secondary));
                color: white;
                border-radius: 15px;
                padding: 2rem;
                margin-bottom: 2rem;
                box-shadow: 0 10px 25px -5px rgba(99, 102, 241, 0.3);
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
                box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
            }

            .stat-icon {
                width: 60px;
                height: 60px;
                border-radius: 12px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.5rem;
                margin-bottom: 1rem;
            }

            .stat-number {
                font-size: 2rem;
                font-weight: 700;
                margin-bottom: 0.5rem;
            }

            .stat-title {
                color: var(--gray);
                font-weight: 500;
                margin-bottom: 0;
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
                box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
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
                background: linear-gradient(135deg, var(--primary), var(--secondary));
                color: white;
            }

            .btn-modern {
                background: linear-gradient(135deg, var(--primary), var(--secondary));
                border: none;
                border-radius: 8px;
                padding: 10px 20px;
                font-weight: 500;
                transition: all 0.3s ease;
            }

            .btn-modern:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(99, 102, 241, 0.3);
            }

            .recent-activity {
                background: white;
                border-radius: 12px;
                padding: 1.5rem;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            }

            .activity-item {
                padding: 1rem 0;
                border-bottom: 1px solid #e5e7eb;
            }

            .activity-item:last-child {
                border-bottom: none;
            }
        </style>
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />
        <jsp:include page="../components/back-button.jsp" />

        <div class="container-fluid py-4">
            <!-- Header del Dashboard -->
            <div class="dashboard-header">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h1 class="display-5 fw-bold mb-2">Panel de Administración</h1>
                        <p class="lead mb-0 opacity-75">Gestiona tu sistema de ventas de forma eficiente</p>
                    </div>
                    <div class="col-md-4 text-end">
                        <div class="bg-white bg-opacity-20 rounded-pill px-3 py-2 d-inline-block">
                            <i class="bi bi-calendar-check me-2"></i>
                            <span id="current-date"></span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Estadísticas principales -->
            <div class="row g-4 mb-5">
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card">
                        <div class="stat-icon bg-primary bg-opacity-10 text-primary">
                            <i class="bi bi-people"></i>
                        </div>
                        <div class="stat-number text-dark">156</div>
                        <div class="stat-title">Total Usuarios</div>
                        <div class="text-success small mt-2">
                            <i class="bi bi-arrow-up"></i> 12% este mes
                        </div>
                    </div>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card">
                        <div class="stat-icon bg-success bg-opacity-10 text-success">
                            <i class="bi bi-box-seam"></i>
                        </div>
                        <div class="stat-number text-dark">342</div>
                        <div class="stat-title">Productos Activos</div>
                        <div class="text-success small mt-2">
                            <i class="bi bi-arrow-up"></i> 8% este mes
                        </div>
                    </div>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card">
                        <div class="stat-icon bg-warning bg-opacity-10 text-warning">
                            <i class="bi bi-cart-check"></i>
                        </div>
                        <div class="stat-number text-dark">89</div>
                        <div class="stat-title">Ventas Hoy</div>
                        <div class="text-success small mt-2">
                            <i class="bi bi-arrow-up"></i> 15% vs ayer
                        </div>
                    </div>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="stat-card">
                        <div class="stat-icon bg-danger bg-opacity-10 text-danger">
                            <i class="bi bi-currency-dollar"></i>
                        </div>
                        <div class="stat-number text-dark">$12,458</div>
                        <div class="stat-title">Ingresos Mensuales</div>
                        <div class="text-success small mt-2">
                            <i class="bi bi-arrow-up"></i> 22% este mes
                        </div>
                    </div>
                </div>
            </div>

            <!-- Acciones principales -->
            <div class="row g-4 mb-5">
                <div class="col-12">
                    <h3 class="fw-bold mb-4">Acciones Rápidas</h3>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-people"></i>
                        </div>
                        <h5 class="fw-bold">Gestión de Usuarios</h5>
                        <p class="text-muted mb-3">Administra usuarios, roles y permisos del sistema</p>
                        <a href="<%= contextPath %>/usuarios" class="btn btn-modern text-white w-100">
                            Gestionar Usuarios
                        </a>
                    </div>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-box-seam"></i>
                        </div>
                        <h5 class="fw-bold">Gestión de Productos</h5>
                        <p class="text-muted mb-3">Administra catálogo, inventario y categorías</p>
                        <a href="<%= contextPath %>/productos" class="btn btn-modern text-white w-100">
                            Gestionar Productos
                        </a>
                    </div>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-graph-up"></i>
                        </div>
                        <h5 class="fw-bold">Reportes</h5>
                        <p class="text-muted mb-3">Analiza ventas, ingresos y estadísticas</p>
                        <a href="<%= contextPath %>/admin/reportes.jsp" class="btn btn-modern text-white w-100">
                            Ver Reportes
                        </a>
                    </div>
                </div>
                <div class="col-xl-3 col-md-6">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-gear"></i>
                        </div>
                        <h5 class="fw-bold">Configuración</h5>
                        <p class="text-muted mb-3">Configura parámetros del sistema</p>
                        <a href="<%= contextPath %>/admin/configuracion.jsp" class="btn btn-modern text-white w-100">
                            Configurar
                        </a>
                    </div>
                </div>
            </div>

            <!-- Contenido secundario -->
            <div class="row g-4">
                <!-- Actividad Reciente -->
                <div class="col-xl-8">
                    <div class="recent-activity">
                        <h5 class="fw-bold mb-4">Actividad Reciente</h5>
                        <div class="activity-item">
                            <div class="d-flex align-items-center">
                                <div class="bg-primary bg-opacity-10 rounded p-2 me-3">
                                    <i class="bi bi-person-plus text-primary"></i>
                                </div>
                                <div class="flex-grow-1">
                                    <h6 class="mb-1">Nuevo usuario registrado</h6>
                                    <p class="text-muted mb-0">Usuario "maria_g" se registró como cliente</p>
                                </div>
                                <small class="text-muted">Hace 5 min</small>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="d-flex align-items-center">
                                <div class="bg-success bg-opacity-10 rounded p-2 me-3">
                                    <i class="bi bi-cart-check text-success"></i>
                                </div>
                                <div class="flex-grow-1">
                                    <h6 class="mb-1">Venta completada</h6>
                                    <p class="text-muted mb-0">Orden #00452 por $245.99</p>
                                </div>
                                <small class="text-muted">Hace 15 min</small>
                            </div>
                        </div>
                        <div class="activity-item">
                            <div class="d-flex align-items-center">
                                <div class="bg-warning bg-opacity-10 rounded p-2 me-3">
                                    <i class="bi bi-box text-warning"></i>
                                </div>
                                <div class="flex-grow-1">
                                    <h6 class="mb-1">Stock bajo</h6>
                                    <p class="text-muted mb-0">iPhone 14 - Solo 2 unidades en stock</p>
                                </div>
                                <small class="text-muted">Hace 1 hora</small>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Estado del Sistema -->
                <div class="col-xl-4">
                    <div class="recent-activity">
                        <h5 class="fw-bold mb-4">Estado del Sistema</h5>
                        <div class="mb-3">
                            <div class="d-flex justify-content-between mb-1">
                                <span>Uso de CPU</span>
                                <span>42%</span>
                            </div>
                            <div class="progress" style="height: 8px;">
                                <div class="progress-bar bg-primary" style="width: 42%"></div>
                            </div>
                        </div>
                        <div class="mb-3">
                            <div class="d-flex justify-content-between mb-1">
                                <span>Uso de Memoria</span>
                                <span>65%</span>
                            </div>
                            <div class="progress" style="height: 8px;">
                                <div class="progress-bar bg-success" style="width: 65%"></div>
                            </div>
                        </div>
                        <div class="mb-3">
                            <div class="d-flex justify-content-between mb-1">
                                <span>Almacenamiento</span>
                                <span>78%</span>
                            </div>
                            <div class="progress" style="height: 8px;">
                                <div class="progress-bar bg-warning" style="width: 78%"></div>
                            </div>
                        </div>
                        <div class="text-center mt-4">
                            <div class="bg-light rounded p-3">
                                <i class="bi bi-check-circle-fill text-success fs-1"></i>
                                <p class="mb-0 mt-2 fw-medium">Sistema Operativo Normalmente</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Mostrar fecha actual
            const now = new Date();
            const options = {
                weekday: 'long',
                year: 'numeric',
                month: 'long',
                day: 'numeric'
            };
            document.getElementById('current-date').textContent =
                    now.toLocaleDateString('es-ES', options);
        </script>
    </body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String contextPath = request.getContextPath();
    
    // Determinar el color según el rol
    String roleColor = "";
    String roleIcon = "";
    if ("ADMIN".equals(usuario.getRol())) {
        roleColor = "danger";
        roleIcon = "bi-shield-fill";
    } else if ("VENDEDOR".equals(usuario.getRol())) {
        roleColor = "warning";
        roleIcon = "bi-person-badge";
    } else {
        roleColor = "info";
        roleIcon = "bi-person";
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <!-- Bootstrap Icons -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            .navbar-custom {
                background: linear-gradient(135deg, #6366f1, #8b5cf6);
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            }

            .user-badge {
                background: rgba(255, 255, 255, 0.1);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 20px;
                padding: 8px 16px;
            }

            .nav-link {
                font-weight: 500;
                border-radius: 8px;
                margin: 0 2px;
                transition: all 0.3s ease;
            }

            .nav-link:hover {
                background-color: rgba(255, 255, 255, 0.1);
                transform: translateY(-1px);
            }
        </style>
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
            <div class="container">
                <!-- Logo y Brand -->
                <a class="navbar-brand d-flex align-items-center" href="
                   <% if ("ADMIN".equals(usuario.getRol())) { %>
                   <%= contextPath %>/admin/dashboard.jsp
                   <% } else if ("VENDEDOR".equals(usuario.getRol())) { %>
                   <%= contextPath %>/vendedor/dashboard.jsp
                   <% } else { %>
                   <%= contextPath %>/cliente/catalogo.jsp
                   <% } %>">
                    <i class="bi bi-graph-up-arrow me-2"></i>
                    Tech. ServNet
                </a>

                <!-- Botón toggle para móviles -->
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <!-- Contenido del navbar -->
                <div class="collapse navbar-collapse" id="navbarMain">
                    <!-- Menú de navegación -->
                    <ul class="navbar-nav me-auto">
                        <% if ("ADMIN".equals(usuario.getRol())) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/admin/dashboard.jsp">
                                <i class="bi bi-speedometer2 me-1"></i>Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/usuarios">
                                <i class="bi bi-people me-1"></i>Usuarios
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/productos">
                                <i class="bi bi-box-seam me-1"></i>Productos
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/configuracion">
                                <i class="bi bi-gear me-1"></i>Mi Configuración
                            </a>
                        </li>
                        <% } else if ("VENDEDOR".equals(usuario.getRol())) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/vendedor/dashboard.jsp">
                                <i class="bi bi-speedometer2 me-1"></i>Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/ventas">
                                <i class="bi bi-cart-plus me-1"></i>Registrar Venta
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/ventas?action=historial">
                                <i class="bi bi-clock-history me-1"></i>Historial Ventas
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/productos">
                                <i class="bi bi-box-seam me-1"></i>Productos
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/configuracion">
                                <i class="bi bi-gear me-1"></i>Mi Configuración
                            </a>
                        </li>
                        <% } else if ("CLIENTE".equals(usuario.getRol())) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/catalogo">
                                <i class="bi bi-grid me-1"></i>Catálogo
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/cliente/carrito">
                                <i class="bi bi-cart me-1"></i>Carrito
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/compra?action=historial">
                                <i class="bi bi-clock-history me-1"></i>Mis Compras
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= contextPath %>/configuracion">
                                <i class="bi bi-gear me-1"></i>Mi Configuración
                            </a>
                        </li>
                        <% } %>
                    </ul>

                    <!-- Información de usuario y logout -->
                    <div class="navbar-nav align-items-center">
                        <div class="user-badge me-3">
                            <i class="bi <%= roleIcon %> text-<%= roleColor %> me-1"></i>
                            <span class="fw-medium"><%= usuario.getUsername() %></span>
                            <span class="badge bg-<%= roleColor %> ms-2"><%= usuario.getRol() %></span>
                        </div>
                        <a href="<%= contextPath %>/logout" class="btn btn-outline-light btn-sm">
                            <i class="bi bi-box-arrow-right me-1"></i>Cerrar Sesión
                        </a>
                    </div>
                </div>
            </div>
        </nav>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
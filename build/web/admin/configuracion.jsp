<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Mi Configuración - Tech. ServNet</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <style>
            .modern-card {
                background: white;
                border-radius: 12px;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
                border: 1px solid #e5e7eb;
                overflow: hidden;
            }

            .page-header {
                background: linear-gradient(135deg, #8b5cf6 0%, #7c3aed 100%);
                color: white;
                padding: 2rem 0;
                margin-bottom: 2rem;
                border-radius: 0 0 15px 15px;
            }

            .user-avatar {
                width: 100px;
                height: 100px;
                border-radius: 50%;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                font-weight: 700;
                font-size: 2rem;
                margin: 0 auto;
            }

            .info-item {
                border-left: 4px solid #8b5cf6;
                padding-left: 1rem;
                margin-bottom: 1.5rem;
            }

            .form-modern .form-control {
                border-radius: 8px;
                border: 2px solid #e5e7eb;
                padding: 0.75rem;
                transition: all 0.3s ease;
            }

            .form-modern .form-control:focus {
                border-color: #8b5cf6;
                box-shadow: 0 0 0 0.2rem rgba(139, 92, 246, 0.25);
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
                                <i class="bi bi-person-gear me-2"></i>Mi Configuración
                            </h1>
                            <p class="lead mb-0 opacity-75">Gestiona tu información personal</p>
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

                <div class="row">
                    <!-- Información del Perfil -->
                    <div class="col-lg-4 mb-4">
                        <div class="modern-card">
                            <div class="card-body text-center">
                                <div class="user-avatar mb-3">
                                    <%= usuario.getUsername().substring(0, 1).toUpperCase() %>
                                </div>
                                <h4 class="fw-bold">
                                    <%= usuario.getNombreCompleto() != null ? usuario.getNombreCompleto() : usuario.getUsername() %>
                                </h4>
                                <p class="text-muted mb-3"><%= usuario.getEmail() %></p>

                                <span class="badge 
                                      <% if ("ADMIN".equals(usuario.getRol())) { %>bg-danger
                                      <% } else if ("VENDEDOR".equals(usuario.getRol())) { %>bg-warning
                                      <% } else { %>bg-info<% } %> fs-6">
                                    <i class="bi 
                                       <% if ("ADMIN".equals(usuario.getRol())) { %>bi-shield-fill
                                       <% } else if ("VENDEDOR".equals(usuario.getRol())) { %>bi-person-badge
                                       <% } else { %>bi-person<% } %> me-1">
                                    </i>
                                    <%= usuario.getRol() %>
                                </span>

                                <div class="mt-4">
                                    <div class="info-item text-start">
                                        <small class="text-muted">Usuario desde</small>
                                        <div class="fw-medium">
                                            <%= usuario.getFechaRegistro().toLocalDate().toString() %>
                                        </div>
                                    </div>

                                    <% if (usuario.getTelefono() != null && !usuario.getTelefono().isEmpty()) { %>
                                    <div class="info-item text-start">
                                        <small class="text-muted">Teléfono</small>
                                        <div class="fw-medium">
                                            <i class="bi bi-telephone me-2"></i><%= usuario.getTelefono() %>
                                        </div>
                                    </div>
                                    <% } %>

                                    <% if (usuario.getGenero() != null && !usuario.getGenero().isEmpty()) { %>
                                    <div class="info-item text-start">
                                        <small class="text-muted">Género</small>
                                        <div class="fw-medium">
                                            <i class="bi bi-gender-ambiguous me-2"></i>
                                            <%= 
                                                "M".equals(usuario.getGenero()) ? "Masculino" : 
                                                "F".equals(usuario.getGenero()) ? "Femenino" : "Otro" 
                                            %>
                                        </div>
                                    </div>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Formulario de Edición -->
                    <div class="col-lg-8">
                        <div class="modern-card">
                            <div class="card-body">
                                <h5 class="card-title mb-4">
                                    <i class="bi bi-pencil-square me-2"></i>Editar Información Personal
                                </h5>

                                <form action="<%= contextPath %>/configuracion" method="post" class="form-modern">
                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="mb-3">
                                                <label class="form-label fw-medium">Nombre Completo</label>
                                                <input type="text" name="nombreCompleto" class="form-control" 
                                                       value="<%= usuario.getNombreCompleto() != null ? usuario.getNombreCompleto() : "" %>"
                                                       placeholder="Ingresa tu nombre completo">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="mb-3">
                                                <label class="form-label fw-medium">Teléfono</label>
                                                <input type="tel" name="telefono" class="form-control" 
                                                       value="<%= usuario.getTelefono() != null ? usuario.getTelefono() : "" %>"
                                                       placeholder="+51 987 654 321">
                                            </div>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label fw-medium">Email</label>
                                        <input type="email" class="form-control" value="<%= usuario.getEmail() %>" readonly>
                                        <div class="form-text">El email no puede ser modificado</div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label fw-medium">Dirección</label>
                                        <textarea name="direccion" class="form-control" rows="3" 
                                                  placeholder="Ingresa tu dirección completa"><%= usuario.getDireccion() != null ? usuario.getDireccion() : "" %></textarea>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="mb-3">
                                                <label class="form-label fw-medium">Fecha de Nacimiento</label>
                                                <input type="date" name="fechaNacimiento" class="form-control" 
                                                       value="<%= usuario.getFechaNacimiento() != null ? usuario.getFechaNacimiento().toString() : "" %>">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="mb-3">
                                                <label class="form-label fw-medium">Género</label>
                                                <select name="genero" class="form-control">
                                                    <option value="">Seleccionar género</option>
                                                    <option value="M" <%= "M".equals(usuario.getGenero()) ? "selected" : "" %>>Masculino</option>
                                                    <option value="F" <%= "F".equals(usuario.getGenero()) ? "selected" : "" %>>Femenino</option>
                                                    <option value="OTRO" <%= "OTRO".equals(usuario.getGenero()) ? "selected" : "" %>>Otro</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="mt-4">
                                        <button type="submit" class="btn btn-primary btn-lg">
                                            <i class="bi bi-check-circle me-2"></i>Guardar Cambios
                                        </button>
                                        <a href="<%= contextPath %>/
                                           <% if ("ADMIN".equals(usuario.getRol())) { %>
                                           admin/dashboard.jsp
                                           <% } else if ("VENDEDOR".equals(usuario.getRol())) { %>
                                           vendedor/dashboard.jsp
                                           <% } else { %>
                                           cliente/catalogo.jsp
                                           <% } %>
                                           " class="btn btn-outline-secondary btn-lg ms-2">
                                            <i class="bi bi-x-circle me-2"></i>Cancelar
                                        </a>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
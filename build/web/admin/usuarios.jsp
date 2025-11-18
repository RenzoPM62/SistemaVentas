<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%@ page import="java.util.List" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
    Usuario usuarioEditar = (Usuario) request.getAttribute("usuarioEditar");
    
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Gestión de Usuarios - Tech. ServNet</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            .modern-card {
                background: white;
                border-radius: 12px;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
                border: 1px solid #e5e7eb;
                overflow: hidden;
            }

            .table-modern th {
                background: linear-gradient(135deg, #6366f1, #8b5cf6);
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

            .btn-action {
                border-radius: 6px;
                font-weight: 500;
                transition: all 0.3s ease;
            }

            .btn-action:hover {
                transform: translateY(-1px);
            }

            .page-header {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                padding: 2rem 0;
                margin-bottom: 2rem;
                border-radius: 0 0 15px 15px;
            }
        </style>
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />

        <!-- AQUÍ INCLUIMOS EL BOTÓN DE VOLVER -->
        <jsp:include page="../components/back-button.jsp" />

        <div class="container-fluid">
            <!-- Header de la página -->
            <div class="page-header">
                <div class="container">
                    <div class="row align-items-center">
                        <div class="col">
                            <h1 class="display-6 fw-bold mb-2">
                                <i class="bi bi-people me-2"></i>Gestión de Usuarios
                            </h1>
                            <p class="lead mb-0 opacity-75">Administra los usuarios del sistema</p>
                        </div>
                        <div class="col-auto">
                            <button class="btn btn-light btn-lg" data-bs-toggle="modal" data-bs-target="#crearUsuarioModal">
                                <i class="bi bi-person-plus me-2"></i>Crear Usuario
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="container">
                <!-- Resto del contenido de usuarios.jsp... -->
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

                <div class="modern-card">
                    <div class="card-body">
                        <table class="table table-modern table-hover">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Usuario</th>
                                    <th>Email</th>
                                    <th>Rol</th>
                                    <th>Fecha Registro</th>
                                    <th>Estado</th>
                                    <th>Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (usuarios != null) { 
                                    for (Usuario user : usuarios) { 
                                %>
                                <tr>
                                    <td><strong>#<%= user.getId() %></strong></td>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="bg-primary bg-opacity-10 rounded p-2 me-2">
                                                <i class="bi bi-person text-primary"></i>
                                            </div>
                                            <div>
                                                <div class="fw-medium"><%= user.getUsername() %></div>
                                            </div>
                                        </div>
                                    </td>
                                    <td><%= user.getEmail() %></td>
                                    <td>
                                        <span class="badge 
                                              <% if ("ADMIN".equals(user.getRol())) { %>bg-danger
                                              <% } else if ("VENDEDOR".equals(user.getRol())) { %>bg-warning
                                              <% } else { %>bg-info<% } %>">
                                            <i class="bi 
                                               <% if ("ADMIN".equals(user.getRol())) { %>bi-shield-fill
                                               <% } else if ("VENDEDOR".equals(user.getRol())) { %>bi-person-badge
                                               <% } else { %>bi-person<% } %> me-1">
                                            </i>
                                            <%= user.getRol() %>
                                        </span>
                                    </td>
                                    <td><%= user.getFechaRegistro() != null ? user.getFechaRegistro().toString() : "N/A" %></td>
                                    <td>
                                        <% if (user.isActivo()) { %>
                                        <span class="badge bg-success">
                                            <i class="bi bi-check-circle me-1"></i>Activo
                                        </span>
                                        <% } else { %>
                                        <span class="badge bg-secondary">
                                            <i class="bi bi-x-circle me-1"></i>Inactivo
                                        </span>
                                        <% } %>
                                    </td>
                                    <td>
                                        <div class="btn-group btn-group-sm">
                                            <button class="btn btn-outline-warning btn-action" 
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#editarUsuarioModal"
                                                    onclick="cargarDatosEdicion(
                                                    <%= user.getId() %>,
                                                                '<%= user.getUsername() %>',
                                                                '<%= user.getEmail() %>',
                                                                '<%= user.getRol() %>'
                                                                )">
                                                <i class="bi bi-pencil"></i> Editar
                                            </button>
                                            <% if (user.isActivo() && user.getId() != usuario.getId()) { %>
                                            <a href="<%= contextPath %>/usuarios?action=eliminar&id=<%= user.getId() %>" 
                                               class="btn btn-outline-danger btn-action"
                                               onclick="return confirm('¿Estás seguro de eliminar este usuario?')">
                                                <i class="bi bi-trash"></i> Eliminar
                                            </a>
                                            <% } else if (user.getId() == usuario.getId()) { %>
                                            <span class="btn btn-outline-secondary disabled">
                                                <i class="bi bi-person"></i> Tú
                                            </span>
                                            <% } %>
                                        </div>
                                    </td>
                                </tr>
                                <% } 
                            } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- Los modales permanecen igual... -->
        <!-- Modal Crear Usuario -->
        <div class="modal fade" id="crearUsuarioModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="bi bi-person-plus me-2"></i>Crear Nuevo Usuario
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <form action="<%= contextPath %>/usuarios" method="post">
                        <input type="hidden" name="action" value="crear">
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label">Usuario</label>
                                <input type="text" name="username" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Contraseña</label>
                                <input type="password" name="password" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Email</label>
                                <input type="email" name="email" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Rol</label>
                                <select name="rol" class="form-control" required>
                                    <option value="ADMIN">Administrador</option>
                                    <option value="VENDEDOR">Vendedor</option>
                                    <option value="CLIENTE">Cliente</option>
                                </select>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn btn-primary">Crear Usuario</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Modal Editar Usuario -->
        <div class="modal fade" id="editarUsuarioModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="bi bi-pencil me-2"></i>Editar Usuario
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <form action="<%= contextPath %>/usuarios" method="post">
                        <input type="hidden" name="action" value="actualizar">
                        <input type="hidden" name="id" id="editarUsuarioId">
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label">Usuario</label>
                                <input type="text" name="username" id="editarUsername" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Nueva Contraseña (dejar vacío para no cambiar)</label>
                                <input type="password" name="password" class="form-control">
                                <div class="form-text">Deja este campo vacío si no quieres cambiar la contraseña</div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Email</label>
                                <input type="email" name="email" id="editarEmail" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Rol</label>
                                <select name="rol" id="editarRol" class="form-control" required>
                                    <option value="ADMIN">Administrador</option>
                                    <option value="VENDEDOR">Vendedor</option>
                                    <option value="CLIENTE">Cliente</option>
                                </select>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn btn-primary">Actualizar Usuario</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
                                                       function cargarDatosEdicion(id, username, email, rol) {
                                                           document.getElementById('editarUsuarioId').value = id;
                                                           document.getElementById('editarUsername').value = username;
                                                           document.getElementById('editarEmail').value = email;
                                                           document.getElementById('editarRol').value = rol;
                                                       }
        </script>
    </body>
</html>
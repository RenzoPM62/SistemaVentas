<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Sistema de Ventas - Login</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            :root {
                --primary-color: #6366f1;
                --secondary-color: #8b5cf6;
            }

            body {
                font-family: 'Inter', sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
            }

            .login-card {
                background: white;
                border-radius: 15px;
                box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
                border: none;
                overflow: hidden;
            }

            .login-header {
                background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
                color: white;
                padding: 2rem;
                text-align: center;
            }

            .login-body {
                padding: 2rem;
            }

            .form-control {
                border-radius: 8px;
                padding: 0.75rem;
                border: 2px solid #e5e7eb;
                transition: all 0.3s ease;
            }

            .form-control:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 0.2rem rgba(99, 102, 241, 0.25);
            }

            .btn-login {
                background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
                border: none;
                border-radius: 8px;
                padding: 0.75rem;
                font-weight: 500;
                transition: all 0.3s ease;
            }

            .btn-login:hover {
                transform: translateY(-2px);
                box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-6 col-lg-5">
                    <div class="login-card">
                        <!-- Header -->
                        <div class="login-header">
                            <h1 class="display-6 fw-bold mb-2">
                                <i class="bi bi-graph-up-arrow me-2"></i>Tech. ServNet
                            </h1>
                            <p class="lead mb-0 opacity-75">Sistema de Gestión de Ventas</p>
                        </div>

                        <!-- Body -->
                        <div class="login-body">
                            <!-- Mensajes de error -->
                            <% 
                                String error = (String) request.getAttribute("error");
                                String message = request.getParameter("message");
                                if (error != null) { 
                            %>
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="bi bi-exclamation-triangle me-2"></i><%= error %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                            <% } %>

                            <% if (message != null) { %>
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                <i class="bi bi-check-circle me-2"></i><%= message %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                            <% } %>

                            <form action="login" method="post">
                                <div class="mb-3">
                                    <label for="username" class="form-label fw-medium">
                                        <i class="bi bi-person me-1"></i>Usuario
                                    </label>
                                    <input type="text" class="form-control" id="username" name="username" 
                                           placeholder="Ingresa tu usuario" required autocomplete="off">
                                </div>

                                <div class="mb-4">
                                    <label for="password" class="form-label fw-medium">
                                        <i class="bi bi-lock me-1"></i>Contraseña
                                    </label>
                                    <input type="password" class="form-control" id="password" name="password" 
                                           placeholder="Ingresa tu contraseña" required autocomplete="off">
                                </div>

                                <button type="submit" class="btn btn-login text-white w-100 mb-3">
                                    <i class="bi bi-box-arrow-in-right me-2"></i>Iniciar Sesión
                                </button>

                                <%
                                    String entorno = System.getProperty("app.environment");
                                    if ("development".equals(entorno) || "dev".equals(entorno)) {
                                %>
                                <div class="card border-warning mt-4">
                                    <div class="card-header bg-warning bg-opacity-10 border-warning">
                                        <h6 class="mb-0 text-warning">
                                            <i class="bi bi-info-circle me-2"></i>Datos de Prueba (Solo Desarrollo)
                                        </h6>
                                    </div>
                                    <div class="card-body">
                                        <small class="text-muted d-block">Admin: admin / admin123</small>
                                        <small class="text-muted d-block">Vendedor: vendedor1 / vendedor123</small>
                                        <small class="text-muted d-block">Cliente: cliente1 / cliente123</small>
                                    </div>
                                </div>
                                <% } %>
                            </form>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <p class="text-white mb-3">¿No tienes una cuenta?</p>
                        <a href="${pageContext.request.contextPath}/registro.jsp" class="btn btn-outline-light">
                            <i class="bi bi-person-plus me-2"></i>Crear Cuenta
                        </a>
                    </div>

                    <!-- Footer -->
                    <div class="text-center mt-4">
                        <small class="text-white opacity-75">
                            &copy; 2024 Tech. ServNet. Todos los derechos reservados.
                        </small>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            // Limpiar campos al cargar la página
            document.addEventListener('DOMContentLoaded', function () {
                document.getElementById('username').value = '';
                document.getElementById('password').value = '';
                document.getElementById('username').focus();
            });

            // Prevenir autocompletado del navegador
            document.getElementById('username').autocomplete = 'off';
            document.getElementById('password').autocomplete = 'off';
        </script>
    </body>
</html>
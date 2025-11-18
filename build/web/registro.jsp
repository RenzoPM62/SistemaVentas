<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Registro - Tech. ServNet</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            :root {
                --primary-color: #10b981;
                --secondary-color: #059669;
            }

            body {
                font-family: 'Inter', sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
            }

            .registro-card {
                background: white;
                border-radius: 15px;
                box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
                border: none;
                overflow: hidden;
            }

            .registro-header {
                background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
                color: white;
                padding: 2rem;
                text-align: center;
            }

            .registro-body {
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
                box-shadow: 0 0 0 0.2rem rgba(16, 185, 129, 0.25);
            }

            .btn-registro {
                background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
                border: none;
                border-radius: 8px;
                padding: 0.75rem;
                font-weight: 500;
                transition: all 0.3s ease;
            }

            .btn-registro:hover {
                transform: translateY(-2px);
                box-shadow: 0 10px 20px rgba(16, 185, 129, 0.3);
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-8 col-lg-6">
                    <div class="registro-card">
                        <!-- Header -->
                        <div class="registro-header">
                            <h1 class="display-6 fw-bold mb-2">
                                <i class="bi bi-person-plus me-2"></i>Crear Cuenta
                            </h1>
                            <p class="lead mb-0 opacity-75">Únete a Tech. ServNet</p>
                        </div>

                        <!-- Body -->
                        <div class="registro-body">
                            <!-- Mensajes de error -->
                            <% 
                                String error = request.getParameter("error");
                                if (error != null) { 
                            %>
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="bi bi-exclamation-triangle me-2"></i><%= error %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                            <% } %>

                            <form action="registro" method="post" id="registroForm">
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label class="form-label fw-medium">
                                                <i class="bi bi-person me-1"></i>Usuario *
                                            </label>
                                            <input type="text" 
                                                   name="username" 
                                                   class="form-control" 
                                                   placeholder="Ej: juanperez" 
                                                   required 
                                                   minlength="3"
                                                   autocomplete="off">
                                            <div class="form-text">Mínimo 3 caracteres</div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label class="form-label fw-medium">
                                                <i class="bi bi-envelope me-1"></i>Email *
                                            </label>
                                            <input type="email" 
                                                   name="email" 
                                                   class="form-control" 
                                                   placeholder="ejemplo@correo.com" 
                                                   required
                                                   autocomplete="off">
                                        </div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-medium">
                                        <i class="bi bi-person-badge me-1"></i>Nombre Completo
                                    </label>
                                    <input type="text" 
                                           name="nombreCompleto" 
                                           class="form-control" 
                                           placeholder="Juan Pérez García"
                                           autocomplete="off">
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label class="form-label fw-medium">
                                                <i class="bi bi-lock me-1"></i>Contraseña *
                                            </label>
                                            <input type="password" 
                                                   name="password" 
                                                   class="form-control" 
                                                   id="password"
                                                   placeholder="Mínimo 6 caracteres" 
                                                   required 
                                                   minlength="6"
                                                   autocomplete="new-password">
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label class="form-label fw-medium">
                                                <i class="bi bi-lock-fill me-1"></i>Confirmar Contraseña *
                                            </label>
                                            <input type="password" 
                                                   name="confirmPassword" 
                                                   class="form-control" 
                                                   id="confirmPassword"
                                                   placeholder="Repite tu contraseña" 
                                                   required
                                                   autocomplete="new-password">
                                            <div class="form-text" id="passwordMatch"></div>
                                        </div>
                                    </div>
                                </div>

                                <div class="mb-4">
                                    <label class="form-label fw-medium">
                                        <i class="bi bi-telephone me-1"></i>Teléfono
                                    </label>
                                    <input type="tel" 
                                           name="telefono" 
                                           class="form-control" 
                                           placeholder="+51 987 654 321"
                                           autocomplete="off">
                                </div>

                                <div class="d-grid gap-2">
                                    <button type="submit" class="btn btn-registro text-white py-2 fw-medium">
                                        <i class="bi bi-person-plus me-2"></i>Crear Cuenta
                                    </button>
                                    <a href="login.jsp" class="btn btn-outline-secondary">
                                        <i class="bi bi-arrow-left me-2"></i>Volver al Login
                                    </a>
                                </div>
                            </form>
                        </div>
                    </div>

                    <!-- Footer -->
                    <div class="text-center mt-4">
                        <small class="text-white opacity-75">
                            &copy; 2024 Tech. ServNet System. Todos los derechos reservados.
                        </small>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                const password = document.getElementById('password');
                const confirmPassword = document.getElementById('confirmPassword');
                const passwordMatch = document.getElementById('passwordMatch');
                const form = document.getElementById('registroForm');

                // Validar coincidencia de contraseñas en tiempo real
                confirmPassword.addEventListener('input', function () {
                    if (password.value !== confirmPassword.value) {
                        passwordMatch.innerHTML = '<span class="text-danger">Las contraseñas no coinciden</span>';
                    } else {
                        passwordMatch.innerHTML = '<span class="text-success">Las contraseñas coinciden</span>';
                    }
                });

                // Validar formulario antes de enviar
                form.addEventListener('submit', function (e) {
                    if (password.value !== confirmPassword.value) {
                        e.preventDefault();
                        alert('Las contraseñas no coinciden');
                        return;
                    }

                    if (password.value.length < 6) {
                        e.preventDefault();
                        alert('La contraseña debe tener al menos 6 caracteres');
                        return;
                    }
                });

            });
        </script>
    </body>
</html>
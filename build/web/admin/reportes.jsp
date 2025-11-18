<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Reportes del Sistema</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />
        <div class="container mt-4">
            <h1>Reportes y Estadísticas</h1>

            <div class="row mt-4">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5>Reporte de Ventas por Mes</h5>
                        </div>
                        <div class="card-body">
                            <table class="table table-sm">
                                <thead>
                                    <tr>
                                        <th>Mes</th>
                                        <th>Ventas</th>
                                        <th>Ingresos</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>Enero 2024</td>
                                        <td>45</td>
                                        <td>$12,450</td>
                                    </tr>
                                    <tr>
                                        <td>Febrero 2024</td>
                                        <td>38</td>
                                        <td>$10,200</td>
                                    </tr>
                                    <tr>
                                        <td>Marzo 2024</td>
                                        <td>52</td>
                                        <td>$14,800</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5>Productos Más Vendidos</h5>
                        </div>
                        <div class="card-body">
                            <ul class="list-group">
                                <li class="list-group-item">iPhone 14 - 25 ventas</li>
                                <li class="list-group-item">Laptop HP - 18 ventas</li>
                                <li class="list-group-item">Auriculares Sony - 15 ventas</li>
                                <li class="list-group-item">Samsung Galaxy - 12 ventas</li>
                                <li class="list-group-item">Tablet Amazon - 8 ventas</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row mt-4">
                <div class="col-md-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>Distribución de Usuarios por Rol</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="alert alert-primary">
                                        <strong>Administradores:</strong> 2 usuarios
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="alert alert-warning">
                                        <strong>Vendedores:</strong> 5 usuarios
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="alert alert-info">
                                        <strong>Clientes:</strong> 35 usuarios
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="mt-4">
                <button class="btn btn-success">Exportar Reporte PDF</button>
                <button class="btn btn-primary">Exportar a Excel</button>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENDEDOR".equals(usuario.getRol())) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Registrar Venta</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <jsp:include page="../navbar.jsp" />
        <div class="container mt-4">
            <h1>Registrar Nueva Venta</h1>
            <p>Página en construcción...</p>
            <a href="dashboard.jsp" class="btn btn-secondary">Volver al Dashboard</a>
        </div>
    </body>
</html>
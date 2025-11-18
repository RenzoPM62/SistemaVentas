<%-- cliente/dashboard.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
    <head>
        <title>Dashboard - Cliente</title>
    </head>
    <body>
        <h1>Bienvenido Cliente</h1>
        <div>
            <a href="${pageContext.request.contextPath}/cliente/catalogo">Ver Catálogo</a>
            <a href="${pageContext.request.contextPath}/cliente/carrito">Mi Carrito</a>
            <a href="${pageContext.request.contextPath}/cliente/historial">Historial de Compras</a>
        </div>
    </body>
</html>
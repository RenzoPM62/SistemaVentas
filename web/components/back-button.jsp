<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%
    Usuario user = (Usuario) session.getAttribute("usuario");
    String dashboardUrl = "";
    
    if (user != null) {
        if ("ADMIN".equals(user.getRol())) {
            dashboardUrl = request.getContextPath() + "/admin/dashboard.jsp";
        } else if ("VENDEDOR".equals(user.getRol())) {
            dashboardUrl = request.getContextPath() + "/vendedor/dashboard.jsp";
        } else {
            dashboardUrl = request.getContextPath() + "/cliente/catalogo.jsp";
        }
    }
%>

<% if (user != null) { %>
<div class="container mt-3">
    <a href="<%= dashboardUrl %>" class="btn btn-outline-primary btn-sm">
        <i class="bi bi-arrow-left me-1"></i>Volver al Dashboard
    </a>
</div>
<% } %>
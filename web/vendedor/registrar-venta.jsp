<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.sistemaventas.model.Usuario" %>
<%@ page import="com.sistemaventas.model.Producto" %>
<%@ page import="java.util.List" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENDEDOR".equals(usuario.getRol())) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    List<Usuario> clientes = (List<Usuario>) request.getAttribute("clientes");
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Registrar Venta - Tech. ServNet</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <style>
            .modern-card {
                background: white;
                border-radius: 12px;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
                border: 1px solid #e5e7eb;
            }

            .page-header {
                background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
                color: white;
                padding: 2rem 0;
                margin-bottom: 2rem;
                border-radius: 0 0 15px 15px;
            }

            .product-card {
                border: 2px solid #e5e7eb;
                border-radius: 8px;
                padding: 1rem;
                margin-bottom: 1rem;
                transition: all 0.3s ease;
            }

            .product-card:hover {
                border-color: #f59e0b;
            }

            .product-card.selected {
                border-color: #10b981;
                background-color: #f0fdf4;
            }

            .total-box {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border-radius: 12px;
                padding: 1.5rem;
                text-align: center;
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
                                <i class="bi bi-cart-plus me-2"></i>Registrar Nueva Venta
                            </h1>
                            <p class="lead mb-0 opacity-75">Registra una nueva venta en el sistema</p>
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

                <form action="<%= contextPath %>/ventas" method="post" id="formVenta">
                    <input type="hidden" name="action" value="registrar">

                    <div class="row">
                        <!-- Información del Cliente -->
                        <div class="col-lg-4">
                            <div class="modern-card mb-4">
                                <div class="card-body">
                                    <h5 class="card-title mb-4">
                                        <i class="bi bi-person me-2"></i>Información del Cliente
                                    </h5>

                                    <div class="mb-3">
                                        <label class="form-label fw-medium">Seleccionar Cliente</label>
                                        <select name="clienteId" class="form-control" required>
                                            <option value="">Seleccionar cliente...</option>
                                            <% for (Usuario cliente : clientes) { %>
                                            <option value="<%= cliente.getId() %>">
                                                <%= cliente.getNombreCompleto() %> - <%= cliente.getEmail() %>
                                            </option>
                                            <% } %>
                                        </select>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label fw-medium">Vendedor</label>
                                        <input type="text" class="form-control" value="<%= usuario.getNombreCompleto() %>" readonly>
                                    </div>
                                </div>
                            </div>

                            <!-- Resumen de la Venta -->
                            <div class="modern-card">
                                <div class="card-body">
                                    <h5 class="card-title mb-4">
                                        <i class="bi bi-receipt me-2"></i>Resumen de Venta
                                    </h5>

                                    <div class="total-box mb-3">
                                        <h6 class="mb-2">Total de la Venta</h6>
                                        <h2 class="fw-bold" id="totalVenta">$0.00</h2>
                                    </div>

                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-success btn-lg">
                                            <i class="bi bi-check-circle me-2"></i>Registrar Venta
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Productos -->
                        <div class="col-lg-8">
                            <div class="modern-card">
                                <div class="card-body">
                                    <h5 class="card-title mb-4">
                                        <i class="bi bi-box-seam me-2"></i>Seleccionar Productos
                                    </h5>

                                    <!-- Búsqueda de productos -->
                                    <div class="row mb-4">
                                        <div class="col-md-8">
                                            <input type="text" class="form-control" id="buscarProducto" 
                                                   placeholder="Buscar productos por nombre...">
                                        </div>
                                        <div class="col-md-4">
                                            <select class="form-control" id="filtroCategoria">
                                                <option value="">Todas las categorías</option>
                                                <option value="Tecnología">Tecnología</option>
                                                <option value="Audio">Audio</option>
                                                <option value="Electrodomésticos">Electrodomésticos</option>
                                            </select>
                                        </div>
                                    </div>

                                    <!-- Lista de productos -->
                                    <div class="row" id="listaProductos">
                                        <% for (Producto producto : productos) { 
                                            if (producto.isActivo() && producto.getStock() > 0) { 
                                        %>
                                        <div class="col-md-6 mb-3 producto-item" 
                                             data-nombre="<%= producto.getNombre().toLowerCase() %>"
                                             data-categoria="<%= producto.getCategoria() %>">
                                            <div class="product-card">
                                                <div class="row align-items-center">
                                                    <div class="col-3">
                                                        <% if (producto.getImagen() != null && !producto.getImagen().isEmpty()) { %>
                                                        <img src="<%= producto.getImagen() %>" alt="<%= producto.getNombre() %>" 
                                                             class="img-fluid rounded" style="height: 60px; object-fit: cover;">
                                                        <% } else { %>
                                                        <div class="bg-light rounded d-flex align-items-center justify-content-center" 
                                                             style="height: 60px;">
                                                            <i class="bi bi-image text-muted"></i>
                                                        </div>
                                                        <% } %>
                                                    </div>
                                                    <div class="col-6">
                                                        <h6 class="mb-1 fw-medium"><%= producto.getNombre() %></h6>
                                                        <p class="text-muted mb-1 small"><%= producto.getCategoria() %></p>
                                                        <p class="text-success fw-bold mb-0">$<%= producto.getPrecio() %></p>
                                                        <small class="text-muted">Stock: <%= producto.getStock() %></small>
                                                    </div>
                                                    <div class="col-3">
                                                        <input type="number" name="cantidad" 
                                                               data-precio="<%= producto.getPrecio() %>"
                                                               data-producto="<%= producto.getId() %>"
                                                               class="form-control form-control-sm cantidad-producto" 
                                                               min="0" max="<%= producto.getStock() %>" 
                                                               value="0" 
                                                               onchange="actualizarTotal()">
                                                        <input type="hidden" name="productoId" value="<%= producto.getId() %>">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <% } 
                                    } %>
                                    </div>

                                    <% if (productos.isEmpty()) { %>
                                    <div class="text-center py-4">
                                        <i class="bi bi-inbox display-1 text-muted"></i>
                                        <h5 class="text-muted mt-3">No hay productos disponibles</h5>
                                        <p class="text-muted">No hay productos en stock para realizar ventas.</p>
                                    </div>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
                                                                   // Filtro de productos
                                                                   document.getElementById('buscarProducto').addEventListener('input', filtrarProductos);
                                                                   document.getElementById('filtroCategoria').addEventListener('change', filtrarProductos);

                                                                   function filtrarProductos() {
                                                                       const texto = document.getElementById('buscarProducto').value.toLowerCase();
                                                                       const categoria = document.getElementById('filtroCategoria').value;
                                                                       const productos = document.querySelectorAll('.producto-item');

                                                                       productos.forEach(producto => {
                                                                           const nombre = producto.getAttribute('data-nombre');
                                                                           const cat = producto.getAttribute('data-categoria');
                                                                           const mostrar = (texto === '' || nombre.includes(texto)) &&
                                                                                   (categoria === '' || cat === categoria);

                                                                           producto.style.display = mostrar ? 'block' : 'none';
                                                                       });
                                                                   }

                                                                   // Calcular total
                                                                   function actualizarTotal() {
                                                                       let total = 0;
                                                                       const cantidades = document.querySelectorAll('.cantidad-producto');

                                                                       cantidades.forEach(input => {
                                                                           const cantidad = parseInt(input.value) || 0;
                                                                           const precio = parseFloat(input.getAttribute('data-precio'));
                                                                           total += cantidad * precio;
                                                                       });

                                                                       document.getElementById('totalVenta').textContent = '$' + total.toFixed(2);
                                                                   }

                                                                   // Validar formulario
                                                                   document.getElementById('formVenta').addEventListener('submit', function (e) {
                                                                       const clienteId = document.querySelector('select[name="clienteId"]').value;
                                                                       const cantidades = document.querySelectorAll('.cantidad-producto');
                                                                       let tieneProductos = false;

                                                                       cantidades.forEach(input => {
                                                                           if (parseInt(input.value) > 0) {
                                                                               tieneProductos = true;
                                                                           }
                                                                       });

                                                                       if (!clienteId) {
                                                                           e.preventDefault();
                                                                           alert('Por favor selecciona un cliente');
                                                                           return;
                                                                       }

                                                                       if (!tieneProductos) {
                                                                           e.preventDefault();
                                                                           alert('Por favor selecciona al menos un producto');
                                                                           return;
                                                                       }
                                                                   });

                                                                   // Inicializar
                                                                   actualizarTotal();
        </script>
    </body>
</html>
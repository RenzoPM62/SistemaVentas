package com.sistemaventas.dao;

import com.sistemaventas.model.Venta;
import com.sistemaventas.model.DetalleVenta;
import com.sistemaventas.model.Usuario;
import com.sistemaventas.model.Producto;
import com.sistemaventas.util.DatabaseConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VentaDAO {

    public boolean registrarVenta(Venta venta, List<DetalleVenta> detalles) {
        Connection conn = null;
        try {
            conn = DatabaseConnection.getConnection();
            conn.setAutoCommit(false); // Iniciar transacción

            // 1. Insertar la venta
            String sqlVenta = "INSERT INTO ventas (cliente_id, vendedor_id, total, estado) VALUES (?, ?, ?, ?)";
            int ventaId;

            try (PreparedStatement stmtVenta = conn.prepareStatement(sqlVenta, Statement.RETURN_GENERATED_KEYS)) {
                stmtVenta.setInt(1, venta.getClienteId());
                stmtVenta.setInt(2, venta.getVendedorId());
                stmtVenta.setBigDecimal(3, venta.getTotal());
                stmtVenta.setString(4, venta.getEstado());

                stmtVenta.executeUpdate();

                // Obtener el ID generado
                ResultSet rs = stmtVenta.getGeneratedKeys();
                if (rs.next()) {
                    ventaId = rs.getInt(1);
                } else {
                    throw new SQLException("No se pudo obtener el ID de la venta");
                }
            }

            // 2. Insertar los detalles de venta y actualizar stock
            String sqlDetalle = "INSERT INTO detalle_venta (venta_id, producto_id, cantidad, precio_unitario, subtotal) VALUES (?, ?, ?, ?, ?)";
            String sqlActualizarStock = "UPDATE productos SET stock = stock - ? WHERE id = ?";

            try (PreparedStatement stmtDetalle = conn.prepareStatement(sqlDetalle); PreparedStatement stmtStock = conn.prepareStatement(sqlActualizarStock)) {

                for (DetalleVenta detalle : detalles) {
                    // Insertar detalle
                    stmtDetalle.setInt(1, ventaId);
                    stmtDetalle.setInt(2, detalle.getProductoId());
                    stmtDetalle.setInt(3, detalle.getCantidad());
                    stmtDetalle.setBigDecimal(4, detalle.getPrecioUnitario());
                    stmtDetalle.setBigDecimal(5, detalle.getSubtotal());
                    stmtDetalle.addBatch();

                    // Actualizar stock
                    stmtStock.setInt(1, detalle.getCantidad());
                    stmtStock.setInt(2, detalle.getProductoId());
                    stmtStock.addBatch();
                }

                stmtDetalle.executeBatch();
                stmtStock.executeBatch();
            }

            conn.commit();
            return true;

        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
            return false;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    public List<Venta> obtenerVentasPorVendedor(int vendedorId) {
        List<Venta> ventas = new ArrayList<>();
        String sql = "SELECT v.*, c.nombre_completo as cliente_nombre, c.email as cliente_email "
                + "FROM ventas v "
                + "JOIN usuarios c ON v.cliente_id = c.id "
                + "WHERE v.vendedor_id = ? "
                + "ORDER BY v.fecha_venta DESC";

        try (Connection conn = DatabaseConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, vendedorId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Venta venta = mapVenta(rs);

                // Agregar información del cliente
                Usuario cliente = new Usuario();
                cliente.setNombreCompleto(rs.getString("cliente_nombre"));
                cliente.setEmail(rs.getString("cliente_email"));
                venta.setCliente(cliente);

                ventas.add(venta);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return ventas;
    }

    public Venta obtenerVentaConDetalles(int ventaId) {
        String sqlVenta = "SELECT v.*, c.nombre_completo as cliente_nombre, ve.nombre_completo as vendedor_nombre "
                + "FROM ventas v "
                + "JOIN usuarios c ON v.cliente_id = c.id "
                + "JOIN usuarios ve ON v.vendedor_id = ve.id "
                + "WHERE v.id = ?";

        String sqlDetalles = "SELECT dv.*, p.nombre as producto_nombre, p.descripcion as producto_descripcion "
                + "FROM detalle_venta dv "
                + "JOIN productos p ON dv.producto_id = p.id "
                + "WHERE dv.venta_id = ?";

        try (Connection conn = DatabaseConnection.getConnection(); PreparedStatement stmtVenta = conn.prepareStatement(sqlVenta); PreparedStatement stmtDetalles = conn.prepareStatement(sqlDetalles)) {

            // Obtener datos de la venta
            stmtVenta.setInt(1, ventaId);
            ResultSet rsVenta = stmtVenta.executeQuery();

            if (rsVenta.next()) {
                Venta venta = mapVenta(rsVenta);

                // Agregar información del cliente y vendedor
                Usuario cliente = new Usuario();
                cliente.setNombreCompleto(rsVenta.getString("cliente_nombre"));
                venta.setCliente(cliente);

                Usuario vendedor = new Usuario();
                vendedor.setNombreCompleto(rsVenta.getString("vendedor_nombre"));
                venta.setVendedor(vendedor);

                // Obtener detalles de la venta
                stmtDetalles.setInt(1, ventaId);
                ResultSet rsDetalles = stmtDetalles.executeQuery();

                List<DetalleVenta> detalles = new ArrayList<>();
                while (rsDetalles.next()) {
                    DetalleVenta detalle = mapDetalleVenta(rsDetalles);

                    // Agregar información del producto
                    Producto producto = new Producto();
                    producto.setNombre(rsDetalles.getString("producto_nombre"));
                    producto.setDescripcion(rsDetalles.getString("producto_descripcion"));
                    detalle.setProducto(producto);

                    detalles.add(detalle);
                }

                venta.setDetalles(detalles);
                return venta;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    private Venta mapVenta(ResultSet rs) throws SQLException {
        Venta venta = new Venta();
        venta.setId(rs.getInt("id"));
        venta.setClienteId(rs.getInt("cliente_id"));
        venta.setVendedorId(rs.getInt("vendedor_id"));
        venta.setFechaVenta(rs.getTimestamp("fecha_venta").toLocalDateTime());
        venta.setTotal(rs.getBigDecimal("total"));
        venta.setEstado(rs.getString("estado"));
        return venta;
    }

    private DetalleVenta mapDetalleVenta(ResultSet rs) throws SQLException {
        DetalleVenta detalle = new DetalleVenta();
        detalle.setId(rs.getInt("id"));
        detalle.setVentaId(rs.getInt("venta_id"));
        detalle.setProductoId(rs.getInt("producto_id"));
        detalle.setCantidad(rs.getInt("cantidad"));
        detalle.setPrecioUnitario(rs.getBigDecimal("precio_unitario"));
        detalle.setSubtotal(rs.getBigDecimal("subtotal"));
        return detalle;
    }

    //CLIENTE
    
    public List<Venta> obtenerVentasPorCliente(int clienteId) {
        List<Venta> ventas = new ArrayList<>();
        String sql = "SELECT v.*, u.nombre_completo as vendedor_nombre "
                + "FROM ventas v "
                + "JOIN usuarios u ON v.vendedor_id = u.id "
                + "WHERE v.cliente_id = ? "
                + "ORDER BY v.fecha_venta DESC";

        try (Connection conn = DatabaseConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, clienteId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Venta venta = mapVenta(rs);

                // Agregar información del vendedor
                Usuario vendedor = new Usuario();
                vendedor.setNombreCompleto(rs.getString("vendedor_nombre"));
                venta.setVendedor(vendedor);

                ventas.add(venta);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return ventas;
    }
}

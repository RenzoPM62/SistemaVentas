package com.sistemaventas.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

public class Venta {

    private int id;
    private int clienteId;
    private int vendedorId;
    private LocalDateTime fechaVenta;
    private BigDecimal total;
    private String estado;
    private Usuario cliente;
    private Usuario vendedor;
    private List<DetalleVenta> detalles;

    // Constructores
    public Venta() {
    }

    public Venta(int id, int clienteId, int vendedorId, LocalDateTime fechaVenta,
            BigDecimal total, String estado) {
        this.id = id;
        this.clienteId = clienteId;
        this.vendedorId = vendedorId;
        this.fechaVenta = fechaVenta;
        this.total = total;
        this.estado = estado;
    }

    // Getters y Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getClienteId() {
        return clienteId;
    }

    public void setClienteId(int clienteId) {
        this.clienteId = clienteId;
    }

    public int getVendedorId() {
        return vendedorId;
    }

    public void setVendedorId(int vendedorId) {
        this.vendedorId = vendedorId;
    }

    public LocalDateTime getFechaVenta() {
        return fechaVenta;
    }

    public void setFechaVenta(LocalDateTime fechaVenta) {
        this.fechaVenta = fechaVenta;
    }

    public BigDecimal getTotal() {
        return total;
    }

    public void setTotal(BigDecimal total) {
        this.total = total;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Usuario getCliente() {
        return cliente;
    }

    public void setCliente(Usuario cliente) {
        this.cliente = cliente;
    }

    public Usuario getVendedor() {
        return vendedor;
    }

    public void setVendedor(Usuario vendedor) {
        this.vendedor = vendedor;
    }

    public List<DetalleVenta> getDetalles() {
        return detalles;
    }

    public void setDetalles(List<DetalleVenta> detalles) {
        this.detalles = detalles;
    }
}

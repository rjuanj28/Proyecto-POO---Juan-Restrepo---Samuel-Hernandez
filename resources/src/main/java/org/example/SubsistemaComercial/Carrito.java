package org.example.SubsistemaComercial;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "carrito")
@Data
@NoArgsConstructor
public class Carrito {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name = "fecha_creacion")
    private String fechaCreacion;

    private String estado;
    private String fecha;
    private double total;
    private int cantidad;
    private double subtotal;

    @Column(name = "precio_unit")
    private double precioUnit;

    public Carrito(String fechaCreacion, String estado, String fecha,
                   double total, int cantidad, double subtotal, double precioUnit) {
        this.fechaCreacion = fechaCreacion;
        this.estado = estado;
        this.fecha = fecha;
        this.total = total;
        this.cantidad = cantidad;
        this.subtotal = subtotal;
        this.precioUnit = precioUnit;
    }
}

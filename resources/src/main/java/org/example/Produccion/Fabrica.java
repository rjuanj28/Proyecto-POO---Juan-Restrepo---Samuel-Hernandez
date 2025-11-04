package org.example.Produccion;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "fabrica")
@Data
@NoArgsConstructor
public class Fabrica {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    private int capacidad;
    private int nivelAutomatizacion;
    private String pais;
    private String ciudad;

    public Fabrica(int id, int capacidad, int nivelAutomatizacion, String pais, String ciudad) {
        this.id = id;
        this.capacidad = capacidad;
        this.nivelAutomatizacion = nivelAutomatizacion;
        this.pais = pais;
        this.ciudad = ciudad;
    }
}

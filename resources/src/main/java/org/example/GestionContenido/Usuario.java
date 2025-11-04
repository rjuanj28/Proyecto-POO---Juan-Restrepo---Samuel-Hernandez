package org.example.GestionContenido;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "Usuario")
@Data
@NoArgsConstructor
@Inheritance(strategy = InheritanceType.SINGLE_TABLE)
@DiscriminatorColumn(name = "tipo_usuario", discriminatorType = DiscriminatorType.STRING)
public class Usuario {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    protected int ID;

    protected int passwordHash;
    protected String nombre;
    protected String email;
    protected String rol;
    protected String estadoCuenta;

    public Usuario(int ID, String nombre, String email, String rol, String estadoCuenta, int passwordHash) {
        this.ID = ID;
        this.nombre = nombre;
        this.email = email;
        this.rol = rol;
        this.estadoCuenta = estadoCuenta;
        this.passwordHash = passwordHash;
    }

    @Override
    public String toString() {
        return "Usuario{" +
                "ID=" + ID +
                ", nombre='" + nombre + '\'' +
                ", email='" + email + '\'' +
                ", rol='" + rol + '\'' +
                ", estadoCuenta='" + estadoCuenta + '\'' +
                '}';
    }
}

package com.universidad.modelo;

import jakarta.persistence.*;
import java.io.Serial;
import java.io.Serializable;
import java.math.BigDecimal;

/**
 * Entidad JPA que representa la tabla 'ingrediente' en la base de datos sabor_paisa.
 */
@Entity
@Table(name = "ingrediente")
@NamedNativeQueries({
    @NamedNativeQuery(
        name = "Ingrediente.findAll",
        query = "SELECT * FROM ingrediente ORDER BY id_ingrediente ASC",
        resultClass = Ingrediente.class
    ),
    @NamedNativeQuery(
        name = "Ingrediente.findById",
        query = "SELECT * FROM ingrediente WHERE id_ingrediente = ?",
        resultClass = Ingrediente.class
    )
})
public class Ingrediente implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_ingrediente")
    private Long idIngrediente;
    
    @Column(name = "nombre", nullable = false, length = 200)
    private String nombre;
    
    @Column(name = "unidad_medida", nullable = false, length = 50)
    private String unidadMedida;
    
    @Column(name = "cantidad_inventario", nullable = false, precision = 10, scale = 2)
    private BigDecimal cantidadInventario;
    
    @Column(name = "cantidad_minima", nullable = false, precision = 10, scale = 2)
    private BigDecimal cantidadMinima;
    
    @Column(name = "cantidad_maxima", nullable = false, precision = 10, scale = 2)
    private BigDecimal cantidadMaxima;

    // Constructores
    public Ingrediente() {
        this.cantidadInventario = BigDecimal.ZERO;
        this.cantidadMinima = BigDecimal.ZERO;
        this.cantidadMaxima = BigDecimal.ZERO;
    }

    // Getters y Setters
    public Long getIdIngrediente() {
        return idIngrediente;
    }

    public void setIdIngrediente(Long idIngrediente) {
        this.idIngrediente = idIngrediente;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getUnidadMedida() {
        return unidadMedida;
    }

    public void setUnidadMedida(String unidadMedida) {
        this.unidadMedida = unidadMedida;
    }

    public BigDecimal getCantidadInventario() {
        return cantidadInventario;
    }

    public void setCantidadInventario(BigDecimal cantidadInventario) {
        this.cantidadInventario = cantidadInventario;
    }

    public BigDecimal getCantidadMinima() {
        return cantidadMinima;
    }

    public void setCantidadMinima(BigDecimal cantidadMinima) {
        this.cantidadMinima = cantidadMinima;
    }

    public BigDecimal getCantidadMaxima() {
        return cantidadMaxima;
    }

    public void setCantidadMaxima(BigDecimal cantidadMaxima) {
        this.cantidadMaxima = cantidadMaxima;
    }

    // Método útil para verificar si está bajo en stock
    public boolean isBajoStock() {
        return cantidadInventario.compareTo(cantidadMinima) < 0;
    }

    // Método útil para verificar si está en stock adecuado
    public boolean isStockAdecuado() {
        return cantidadInventario.compareTo(cantidadMinima) >= 0 && 
               cantidadInventario.compareTo(cantidadMaxima) <= 0;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (idIngrediente != null ? idIngrediente.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        if (!(object instanceof Ingrediente)) {
            return false;
        }
        Ingrediente other = (Ingrediente) object;
        if ((this.idIngrediente == null && other.idIngrediente != null) || 
            (this.idIngrediente != null && !this.idIngrediente.equals(other.idIngrediente))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "Ingrediente[id=" + idIngrediente + ", nombre=" + nombre + 
               ", cantidad=" + cantidadInventario + " " + unidadMedida + "]";
    }
}

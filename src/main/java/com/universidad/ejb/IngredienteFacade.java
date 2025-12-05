package com.universidad.ejb;

import com.universidad.modelo.Ingrediente;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

/**
 * Session Bean (EJB) que implementa el patrón Facade para operaciones CRUD
 * sobre la entidad Ingrediente.
 */
@Stateless
public class IngredienteFacade {
    
    @PersistenceContext(unitName = "ProductosPU")
    private EntityManager em;
    
    /**
     * Crea un nuevo ingrediente en la base de datos.
     */
    public void crear(Ingrediente ingrediente) {
        em.persist(ingrediente);
    }
    
    /**
     * Actualiza un ingrediente existente.
     */
    public void editar(Ingrediente ingrediente) {
        em.merge(ingrediente);
    }
    
    /**
     * Elimina un ingrediente por su ID.
     */
    public void eliminar(Long id) {
        Ingrediente ingrediente = em.find(Ingrediente.class, id);
        if (ingrediente != null) {
            em.remove(ingrediente);
        }
    }
    
    /**
     * Busca un ingrediente por su ID.
     */
    public Ingrediente buscarPorId(Long id) {
        return em.find(Ingrediente.class, id);
    }
    
    /**
     * Obtiene todos los ingredientes ordenados por ID.
     */
    @SuppressWarnings("unchecked")
    public List<Ingrediente> buscarTodos() {
        return em.createNativeQuery("SELECT * FROM ingrediente ORDER BY id_ingrediente ASC", Ingrediente.class)
                .getResultList();
    }
    
    /**
     * Busca ingredientes por nombre (búsqueda parcial).
     */
    @SuppressWarnings("unchecked")
    public List<Ingrediente> buscarPorNombre(String nombre) {
        return em.createNativeQuery("SELECT * FROM ingrediente WHERE LOWER(nombre) LIKE LOWER(?)", Ingrediente.class)
                .setParameter(1, "%" + nombre + "%")
                .getResultList();
    }
    
    /**
     * Busca ingredientes con stock bajo (cantidad < mínimo).
     */
    @SuppressWarnings("unchecked")
    public List<Ingrediente> buscarBajoStock() {
        return em.createNativeQuery("SELECT * FROM ingrediente WHERE cantidad_inventario < cantidad_minima ORDER BY nombre", Ingrediente.class)
                .getResultList();
    }
    
    /**
     * Cuenta el total de ingredientes.
     */
    public long contar() {
        return ((Number) em.createNativeQuery("SELECT COUNT(*) FROM ingrediente").getSingleResult()).longValue();
    }
}

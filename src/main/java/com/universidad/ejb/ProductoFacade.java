package com.universidad.ejb;

import com.universidad.modelo.Producto;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.util.List;

/**
 * Session Bean Stateless (EJB) que implementa el patrón Facade para gestionar
 * las operaciones CRUD de la entidad Producto utilizando JPA.
 * 
 * Este EJB actúa como capa de acceso a datos y lógica de negocio.
 */
@Stateless
public class ProductoFacade {
    
    @PersistenceContext(unitName = "ProductosPU")
    private EntityManager em;
    
    /**
     * Obtiene la instancia del EntityManager.
     * @return EntityManager
     */
    protected EntityManager getEntityManager() {
        return em;
    }
    
    /**
     * CREATE - Crea un nuevo producto en la base de datos.
     * @param producto Entidad Producto a persistir
     */
    public void crear(Producto producto) {
        em.persist(producto);
    }
    
    /**
     * UPDATE - Actualiza un producto existente en la base de datos.
     * @param producto Entidad Producto a actualizar
     */
    public void editar(Producto producto) {
        em.merge(producto);
    }
    
    /**
     * DELETE - Elimina un producto de la base de datos.
     * @param producto Entidad Producto a eliminar
     */
    public void eliminar(Producto producto) {
        Producto productoAEliminar = em.merge(producto);
        em.remove(productoAEliminar);
    }
    
    /**
     * DELETE - Elimina un producto por su ID.
     * @param id ID del producto a eliminar
     */
    public void eliminarPorId(Long id) {
        Producto producto = buscarPorId(id);
        if (producto != null) {
            eliminar(producto);
        }
    }
    
    /**
     * SELECT - Busca un producto por su ID.
     * @param id ID del producto
     * @return Producto encontrado o null
     */
    public Producto buscarPorId(Long id) {
        return em.find(Producto.class, id);
    }
    
    /**
     * SELECT - Obtiene todos los productos.
     * @return Lista de todos los productos
     */
    public List<Producto> buscarTodos() {
        TypedQuery<Producto> query = em.createNamedQuery("Producto.findAll", Producto.class);
        return query.getResultList();
    }
    
    /**
     * SELECT - Busca productos por nombre (búsqueda parcial).
     * @param nombre Nombre o parte del nombre del producto
     * @return Lista de productos que coinciden
     */
    public List<Producto> buscarPorNombre(String nombre) {
        TypedQuery<Producto> query = em.createNamedQuery("Producto.findByNombre", Producto.class);
        query.setParameter("nombre", "%" + nombre + "%");
        return query.getResultList();
    }
    
    /**
     * SELECT - Busca productos por categoría.
     * @param categoria Categoría del producto
     * @return Lista de productos de la categoría
     */
    public List<Producto> buscarPorCategoria(String categoria) {
        TypedQuery<Producto> query = em.createNamedQuery("Producto.findByCategoria", Producto.class);
        query.setParameter("categoria", categoria);
        return query.getResultList();
    }
    
    /**
     * SELECT - Obtiene todos los productos activos.
     * @return Lista de productos activos
     */
    public List<Producto> buscarActivos() {
        TypedQuery<Producto> query = em.createNamedQuery("Producto.findActivos", Producto.class);
        return query.getResultList();
    }
    
    /**
     * Busca un producto por su código único.
     * @param codigo Código del producto
     * @return Producto encontrado o null
     */
    public Producto buscarPorCodigo(String codigo) {
        TypedQuery<Producto> query = em.createQuery(
            "SELECT p FROM Producto p WHERE p.codigo = :codigo", Producto.class);
        query.setParameter("codigo", codigo);
        List<Producto> resultados = query.getResultList();
        return resultados.isEmpty() ? null : resultados.getFirst();
    }
    
    /**
     * Cuenta el número total de productos.
     * @return Número total de productos
     */
    public long contarProductos() {
        TypedQuery<Long> query = em.createQuery(
            "SELECT COUNT(p) FROM Producto p", Long.class);
        return query.getSingleResult();
    }
    
    /**
     * Obtiene una lista paginada de productos.
     * @param inicio Índice de inicio
     * @param cantidad Cantidad de registros a retornar
     * @return Lista paginada de productos
     */
    public List<Producto> buscarConPaginacion(int inicio, int cantidad) {
        TypedQuery<Producto> query = em.createNamedQuery("Producto.findAll", Producto.class);
        query.setFirstResult(inicio);
        query.setMaxResults(cantidad);
        return query.getResultList();
    }
}

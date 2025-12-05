package com.universidad.servlet;

import com.universidad.ejb.ProductoFacade;
import com.universidad.modelo.Producto;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

/**
 * Servlet que maneja todas las operaciones CRUD para la entidad Producto.
 * Utiliza el patrón Front Controller para gestionar las peticiones.
 * 
 * Operaciones disponibles:
 * - listar: SELECT de todos los productos
 * - nuevo: Muestra formulario para crear producto
 * - crear: INSERT de nuevo producto
 * - editar: Muestra formulario para editar producto
 * - actualizar: UPDATE de producto existente
 * - eliminar: DELETE de producto
 */
@WebServlet(name = "ProductoServlet", urlPatterns = {"/productos"})
public class ProductoServlet extends HttpServlet {
    
    @EJB
    private ProductoFacade productoFacade;
    
    /**
     * Procesa las peticiones GET (SELECT, formularios de edición/creación).
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        
        if (accion == null) {
            accion = "listar";
        }
        
        try {
            switch (accion) {
                case "listar":
                    listarProductos(request, response);
                    break;
                case "nuevo":
                    mostrarFormularioNuevo(request, response);
                    break;
                case "editar":
                    mostrarFormularioEditar(request, response);
                    break;
                case "eliminar":
                    eliminarProducto(request, response);
                    break;
                case "ver":
                    verDetalleProducto(request, response);
                    break;
                default:
                    listarProductos(request, response);
                    break;
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error al procesar la solicitud: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * Procesa las peticiones POST (INSERT, UPDATE).
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        
        try {
            switch (accion) {
                case "crear":
                    crearProducto(request, response);
                    break;
                case "actualizar":
                    actualizarProducto(request, response);
                    break;
                default:
                    listarProductos(request, response);
                    break;
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error al procesar la solicitud: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * SELECT - Lista todos los productos.
     */
    private void listarProductos(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Producto> productos = productoFacade.buscarTodos();
        request.setAttribute("productos", productos);
        request.setAttribute("totalProductos", productos.size());
        request.getRequestDispatcher("/productos/listar.jsp").forward(request, response);
    }
    
    /**
     * Muestra el formulario para crear un nuevo producto.
     */
    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.getRequestDispatcher("/productos/formulario.jsp").forward(request, response);
    }
    
    /**
     * INSERT - Crea un nuevo producto en la base de datos.
     */
    private void crearProducto(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // Obtener datos del formulario
            String codigo = request.getParameter("codigo");
            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");
            BigDecimal precio = new BigDecimal(request.getParameter("precio"));
            Integer stock = Integer.parseInt(request.getParameter("stock"));
            String categoria = request.getParameter("categoria");
            Boolean activo = request.getParameter("activo") != null;
            
            // Validar que no exista un producto con el mismo código
            Producto existente = productoFacade.buscarPorCodigo(codigo);
            if (existente != null) {
                request.setAttribute("error", "Ya existe un producto con el código: " + codigo);
                request.getRequestDispatcher("/productos/formulario.jsp").forward(request, response);
                return;
            }
            
            // Crear y persistir el producto
            Producto producto = new Producto();
            producto.setCodigo(codigo);
            producto.setNombre(nombre);
            producto.setDescripcion(descripcion);
            producto.setPrecio(precio);
            producto.setStock(stock);
            producto.setCategoria(categoria);
            producto.setActivo(activo);
            
            productoFacade.crear(producto);
            
            request.setAttribute("mensaje", "Producto creado exitosamente");
            response.sendRedirect(request.getContextPath() + "/productos?accion=listar");
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Error en el formato de los datos numéricos");
            request.getRequestDispatcher("/productos/formulario.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error al crear el producto: " + e.getMessage());
            request.getRequestDispatcher("/productos/formulario.jsp").forward(request, response);
        }
    }
    
    /**
     * Muestra el formulario para editar un producto existente.
     */
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        Producto producto = productoFacade.buscarPorId(id);
        
        if (producto != null) {
            request.setAttribute("producto", producto);
            request.getRequestDispatcher("/productos/formulario.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Producto no encontrado");
            listarProductos(request, response);
        }
    }
    
    /**
     * UPDATE - Actualiza un producto existente.
     */
    private void actualizarProducto(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            Long id = Long.parseLong(request.getParameter("id"));
            Producto producto = productoFacade.buscarPorId(id);
            
            if (producto == null) {
                request.setAttribute("error", "Producto no encontrado");
                listarProductos(request, response);
                return;
            }
            
            // Actualizar datos del producto
            producto.setCodigo(request.getParameter("codigo"));
            producto.setNombre(request.getParameter("nombre"));
            producto.setDescripcion(request.getParameter("descripcion"));
            producto.setPrecio(new BigDecimal(request.getParameter("precio")));
            producto.setStock(Integer.parseInt(request.getParameter("stock")));
            producto.setCategoria(request.getParameter("categoria"));
            producto.setActivo(request.getParameter("activo") != null);
            
            productoFacade.editar(producto);
            
            request.setAttribute("mensaje", "Producto actualizado exitosamente");
            response.sendRedirect(request.getContextPath() + "/productos?accion=listar");
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Error en el formato de los datos numéricos");
            Long id = Long.parseLong(request.getParameter("id"));
            Producto producto = productoFacade.buscarPorId(id);
            request.setAttribute("producto", producto);
            request.getRequestDispatcher("/productos/formulario.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error al actualizar el producto: " + e.getMessage());
            listarProductos(request, response);
        }
    }
    
    /**
     * DELETE - Elimina un producto.
     */
    private void eliminarProducto(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            Long id = Long.parseLong(request.getParameter("id"));
            productoFacade.eliminarPorId(id);
            
            request.setAttribute("mensaje", "Producto eliminado exitosamente");
            response.sendRedirect(request.getContextPath() + "/productos?accion=listar");
            
        } catch (Exception e) {
            request.setAttribute("error", "Error al eliminar el producto: " + e.getMessage());
            listarProductos(request, response);
        }
    }
    
    /**
     * SELECT - Muestra el detalle de un producto.
     */
    private void verDetalleProducto(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        Producto producto = productoFacade.buscarPorId(id);
        
        if (producto != null) {
            request.setAttribute("producto", producto);
            request.getRequestDispatcher("/productos/detalle.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Producto no encontrado");
            listarProductos(request, response);
        }
    }
    
    @Override
    public String getServletInfo() {
        return "Servlet para gestión CRUD de Productos con JPA";
    }
}

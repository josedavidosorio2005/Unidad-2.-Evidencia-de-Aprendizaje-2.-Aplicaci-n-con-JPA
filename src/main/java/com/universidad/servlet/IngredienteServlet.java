package com.universidad.servlet;

import com.universidad.ejb.IngredienteFacade;
import com.universidad.modelo.Ingrediente;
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
 * Servlet controlador para gestionar operaciones CRUD de Ingredientes.
 */
@WebServlet(name = "IngredienteServlet", urlPatterns = {"/ingredientes"})
public class IngredienteServlet extends HttpServlet {
    
    @EJB
    private IngredienteFacade ingredienteFacade;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        
        try {
            if (accion == null || accion.equals("listar")) {
                listarIngredientes(request, response);
            } else if (accion.equals("nuevo")) {
                mostrarFormularioNuevo(request, response);
            } else if (accion.equals("editar")) {
                mostrarFormularioEditar(request, response);
            } else if (accion.equals("eliminar")) {
                eliminarIngrediente(request, response);
            } else if (accion.equals("ver")) {
                verDetalle(request, response);
            } else {
                listarIngredientes(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error al procesar la solicitud: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        
        try {
            if (accion.equals("crear")) {
                crearIngrediente(request, response);
            } else if (accion.equals("actualizar")) {
                actualizarIngrediente(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error al procesar la solicitud: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    private void listarIngredientes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Ingrediente> ingredientes = ingredienteFacade.buscarTodos();
        request.setAttribute("ingredientes", ingredientes);
        request.getRequestDispatcher("/ingredientes/listar.jsp").forward(request, response);
    }
    
    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/ingredientes/formulario.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        Ingrediente ingrediente = ingredienteFacade.buscarPorId(id);
        request.setAttribute("ingrediente", ingrediente);
        request.getRequestDispatcher("/ingredientes/formulario.jsp").forward(request, response);
    }
    
    private void crearIngrediente(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Ingrediente ingrediente = new Ingrediente();
        ingrediente.setNombre(request.getParameter("nombre"));
        ingrediente.setUnidadMedida(request.getParameter("unidadMedida"));
        ingrediente.setCantidadInventario(new BigDecimal(request.getParameter("cantidadInventario")));
        ingrediente.setCantidadMinima(new BigDecimal(request.getParameter("cantidadMinima")));
        ingrediente.setCantidadMaxima(new BigDecimal(request.getParameter("cantidadMaxima")));
        
        ingredienteFacade.crear(ingrediente);
        
        response.sendRedirect(request.getContextPath() + "/ingredientes?accion=listar&mensaje=creado");
    }
    
    private void actualizarIngrediente(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        Ingrediente ingrediente = ingredienteFacade.buscarPorId(id);
        
        if (ingrediente != null) {
            ingrediente.setNombre(request.getParameter("nombre"));
            ingrediente.setUnidadMedida(request.getParameter("unidadMedida"));
            ingrediente.setCantidadInventario(new BigDecimal(request.getParameter("cantidadInventario")));
            ingrediente.setCantidadMinima(new BigDecimal(request.getParameter("cantidadMinima")));
            ingrediente.setCantidadMaxima(new BigDecimal(request.getParameter("cantidadMaxima")));
            
            ingredienteFacade.editar(ingrediente);
        }
        
        response.sendRedirect(request.getContextPath() + "/ingredientes?accion=listar&mensaje=actualizado");
    }
    
    private void eliminarIngrediente(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        ingredienteFacade.eliminar(id);
        
        response.sendRedirect(request.getContextPath() + "/ingredientes?accion=listar&mensaje=eliminado");
    }
    
    private void verDetalle(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        Ingrediente ingrediente = ingredienteFacade.buscarPorId(id);
        request.setAttribute("ingrediente", ingrediente);
        request.getRequestDispatcher("/ingredientes/detalle.jsp").forward(request, response);
    }
}

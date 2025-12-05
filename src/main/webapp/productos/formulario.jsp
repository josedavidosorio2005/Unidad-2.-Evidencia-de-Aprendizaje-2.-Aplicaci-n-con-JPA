<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty producto ? 'Nuevo' : 'Editar'} Producto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>${empty producto ? '➕ Crear Nuevo Producto' : '✏️ Editar Producto'}</h1>
        </header>
        
        <!-- Mensajes de error -->
        <c:if test="${not empty error}">
            <div class="alert alert-error">
                ✗ ${error}
            </div>
        </c:if>
        
        <!-- Formulario CRUD -->
        <div class="form-container">
            <form method="post" action="${pageContext.request.contextPath}/productos" class="form">
                <!-- Campo oculto para ID (UPDATE) -->
                <c:if test="${not empty producto}">
                    <input type="hidden" name="id" value="${producto.id}">
                </c:if>
                
                <!-- Campo oculto para acción -->
                <input type="hidden" name="accion" value="${empty producto ? 'crear' : 'actualizar'}">
                
                <!-- Código del producto -->
                <div class="form-group">
                    <label for="codigo" class="form-label">
                        Código del Producto <span class="required">*</span>
                    </label>
                    <input type="text" 
                           id="codigo" 
                           name="codigo" 
                           class="form-control" 
                           value="${producto.codigo}"
                           required
                           maxlength="50"
                           placeholder="Ej: PROD-001">
                    <small class="form-text">Código único para identificar el producto</small>
                </div>
                
                <!-- Nombre del producto -->
                <div class="form-group">
                    <label for="nombre" class="form-label">
                        Nombre del Producto <span class="required">*</span>
                    </label>
                    <input type="text" 
                           id="nombre" 
                           name="nombre" 
                           class="form-control" 
                           value="${producto.nombre}"
                           required
                           maxlength="200"
                           placeholder="Ej: Laptop Dell Inspiron 15">
                    <small class="form-text">Nombre descriptivo del producto</small>
                </div>
                
                <!-- Descripción -->
                <div class="form-group">
                    <label for="descripcion" class="form-label">
                        Descripción
                    </label>
                    <textarea id="descripcion" 
                              name="descripcion" 
                              class="form-control" 
                              rows="4"
                              maxlength="500"
                              placeholder="Descripción detallada del producto...">${producto.descripcion}</textarea>
                    <small class="form-text">Información adicional sobre el producto (máx. 500 caracteres)</small>
                </div>
                
                <!-- Fila de precio y stock -->
                <div class="form-row">
                    <!-- Precio -->
                    <div class="form-group">
                        <label for="precio" class="form-label">
                            Precio <span class="required">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-prefix">$</span>
                            <input type="number" 
                                   id="precio" 
                                   name="precio" 
                                   class="form-control" 
                                   value="${producto.precio}"
                                   required
                                   step="0.01"
                                   min="0"
                                   placeholder="0.00">
                        </div>
                        <small class="form-text">Precio en pesos</small>
                    </div>
                    
                    <!-- Stock -->
                    <div class="form-group">
                        <label for="stock" class="form-label">
                            Stock <span class="required">*</span>
                        </label>
                        <input type="number" 
                               id="stock" 
                               name="stock" 
                               class="form-control" 
                               value="${producto.stock != null ? producto.stock : 0}"
                               required
                               min="0"
                               placeholder="0">
                        <small class="form-text">Cantidad disponible</small>
                    </div>
                </div>
                
                <!-- Categoría -->
                <div class="form-group">
                    <label for="categoria" class="form-label">
                        Categoría
                    </label>
                    <select id="categoria" name="categoria" class="form-control">
                        <option value="">Seleccione una categoría</option>
                        <option value="Electrónica" ${producto.categoria == 'Electrónica' ? 'selected' : ''}>Electrónica</option>
                        <option value="Computación" ${producto.categoria == 'Computación' ? 'selected' : ''}>Computación</option>
                        <option value="Hogar" ${producto.categoria == 'Hogar' ? 'selected' : ''}>Hogar</option>
                        <option value="Ropa" ${producto.categoria == 'Ropa' ? 'selected' : ''}>Ropa</option>
                        <option value="Alimentos" ${producto.categoria == 'Alimentos' ? 'selected' : ''}>Alimentos</option>
                        <option value="Deportes" ${producto.categoria == 'Deportes' ? 'selected' : ''}>Deportes</option>
                        <option value="Juguetes" ${producto.categoria == 'Juguetes' ? 'selected' : ''}>Juguetes</option>
                        <option value="Libros" ${producto.categoria == 'Libros' ? 'selected' : ''}>Libros</option>
                        <option value="Otros" ${producto.categoria == 'Otros' ? 'selected' : ''}>Otros</option>
                    </select>
                    <small class="form-text">Clasificación del producto</small>
                </div>
                
                <!-- Estado (Activo/Inactivo) -->
                <div class="form-group">
                    <div class="checkbox-group">
                        <input type="checkbox" 
                               id="activo" 
                               name="activo" 
                               value="true"
                               ${empty producto || producto.activo ? 'checked' : ''}>
                        <label for="activo" class="checkbox-label">
                            Producto activo
                        </label>
                    </div>
                    <small class="form-text">Indica si el producto está disponible para la venta</small>
                </div>
                
                <!-- Botones de acción -->
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        ${empty producto ? '💾 Crear Producto' : '💾 Actualizar Producto'}
                    </button>
                    <a href="${pageContext.request.contextPath}/productos?accion=listar" class="btn btn-secondary">
                        ❌ Cancelar
                    </a>
                </div>
            </form>
        </div>
        
        <!-- Información adicional -->
        <div class="info-box">
            <h3>ℹ️ Información</h3>
            <p><strong>Operación:</strong> ${empty producto ? 'INSERT (Crear)' : 'UPDATE (Actualizar)'}</p>
            <p><strong>Campos requeridos:</strong> Los campos marcados con <span class="required">*</span> son obligatorios.</p>
            <c:if test="${not empty producto}">
                <p><strong>ID del producto:</strong> ${producto.id}</p>
                <p><strong>Fecha de creación:</strong> ${producto.fechaCreacion}</p>
            </c:if>
        </div>
    </div>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty ingrediente ? 'Nuevo' : 'Editar'} Ingrediente</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🥘 Gestión de Ingredientes - Sabor Paisa</h1>
            <nav>
                <a href="${pageContext.request.contextPath}/">🏠 Inicio</a>
                <a href="${pageContext.request.contextPath}/ingredientes?accion=listar">📋 Ingredientes</a>
            </nav>
        </header>

        <main>
            <div class="form-container">
                <h2>${empty ingrediente ? '➕ Nuevo Ingrediente' : '✏️ Editar Ingrediente'}</h2>
                
                <form action="${pageContext.request.contextPath}/ingredientes" method="post">
                    <input type="hidden" name="accion" value="${empty ingrediente ? 'crear' : 'actualizar'}">
                    <c:if test="${not empty ingrediente}">
                        <input type="hidden" name="id" value="${ingrediente.idIngrediente}">
                    </c:if>

                    <div class="form-group">
                        <label for="nombre">Nombre del Ingrediente: <span class="required">*</span></label>
                        <input type="text" id="nombre" name="nombre" 
                               value="${ingrediente.nombre}" 
                               required maxlength="200"
                               placeholder="Ej: Harina de trigo, Aceite de oliva">
                    </div>

                    <div class="form-group">
                        <label for="unidadMedida">Unidad de Medida: <span class="required">*</span></label>
                        <select id="unidadMedida" name="unidadMedida" required>
                            <option value="">Seleccione una unidad</option>
                            <option value="kg" ${ingrediente.unidadMedida == 'kg' ? 'selected' : ''}>Kilogramos (kg)</option>
                            <option value="g" ${ingrediente.unidadMedida == 'g' ? 'selected' : ''}>Gramos (g)</option>
                            <option value="L" ${ingrediente.unidadMedida == 'L' ? 'selected' : ''}>Litros (L)</option>
                            <option value="mL" ${ingrediente.unidadMedida == 'mL' ? 'selected' : ''}>Mililitros (mL)</option>
                            <option value="unidad" ${ingrediente.unidadMedida == 'unidad' ? 'selected' : ''}>Unidades</option>
                            <option value="paquete" ${ingrediente.unidadMedida == 'paquete' ? 'selected' : ''}>Paquetes</option>
                            <option value="caja" ${ingrediente.unidadMedida == 'caja' ? 'selected' : ''}>Cajas</option>
                        </select>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="cantidadInventario">Cantidad en Inventario: <span class="required">*</span></label>
                            <input type="number" id="cantidadInventario" name="cantidadInventario" 
                                   value="${ingrediente.cantidadInventario}" 
                                   required step="0.01" min="0"
                                   placeholder="Ej: 50.00">
                        </div>

                        <div class="form-group">
                            <label for="cantidadMinima">Cantidad Mínima: <span class="required">*</span></label>
                            <input type="number" id="cantidadMinima" name="cantidadMinima" 
                                   value="${ingrediente.cantidadMinima}" 
                                   required step="0.01" min="0"
                                   placeholder="Ej: 10.00">
                        </div>

                        <div class="form-group">
                            <label for="cantidadMaxima">Cantidad Máxima: <span class="required">*</span></label>
                            <input type="number" id="cantidadMaxima" name="cantidadMaxima" 
                                   value="${ingrediente.cantidadMaxima}" 
                                   required step="0.01" min="0"
                                   placeholder="Ej: 100.00">
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">
                            ${empty ingrediente ? '💾 Crear Ingrediente' : '💾 Actualizar Ingrediente'}
                        </button>
                        <a href="${pageContext.request.contextPath}/ingredientes?accion=listar" class="btn btn-secondary">
                            ❌ Cancelar
                        </a>
                    </div>
                </form>
            </div>
        </main>

        <footer>
            <p>© 2025 Sabor Paisa - Sistema de Gestión de Ingredientes con JPA</p>
        </footer>
    </div>
</body>
</html>

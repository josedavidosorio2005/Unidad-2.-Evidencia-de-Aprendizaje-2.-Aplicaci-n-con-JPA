<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalle del Ingrediente</title>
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
            <div class="detail-container">
                <h2>👁️ Detalle del Ingrediente</h2>
                
                <c:if test="${not empty ingrediente}">
                    <div class="detail-card">
                        <div class="detail-header">
                            <h3>${ingrediente.nombre}</h3>
                            <c:choose>
                                <c:when test="${ingrediente.bajoStock}">
                                    <span class="badge badge-danger">⚠️ Bajo Stock</span>
                                </c:when>
                                <c:when test="${ingrediente.stockAdecuado}">
                                    <span class="badge badge-success">✅ Stock Normal</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-warning">📦 Alto Stock</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        
                        <div class="detail-body">
                            <div class="detail-row">
                                <strong>🔢 ID:</strong>
                                <span>${ingrediente.idIngrediente}</span>
                            </div>
                            
                            <div class="detail-row">
                                <strong>📏 Unidad de Medida:</strong>
                                <span>${ingrediente.unidadMedida}</span>
                            </div>
                            
                            <div class="detail-row">
                                <strong>📦 Cantidad en Inventario:</strong>
                                <span class="highlight">
                                    <fmt:formatNumber value="${ingrediente.cantidadInventario}" pattern="#,##0.00"/> ${ingrediente.unidadMedida}
                                </span>
                            </div>
                            
                            <div class="detail-row">
                                <strong>⚠️ Cantidad Mínima:</strong>
                                <span><fmt:formatNumber value="${ingrediente.cantidadMinima}" pattern="#,##0.00"/> ${ingrediente.unidadMedida}</span>
                            </div>
                            
                            <div class="detail-row">
                                <strong>📊 Cantidad Máxima:</strong>
                                <span><fmt:formatNumber value="${ingrediente.cantidadMaxima}" pattern="#,##0.00"/> ${ingrediente.unidadMedida}</span>
                            </div>
                        </div>
                        
                        <div class="detail-actions">
                            <a href="${pageContext.request.contextPath}/ingredientes?accion=editar&id=${ingrediente.idIngrediente}" 
                               class="btn btn-warning">✏️ Editar</a>
                            <a href="${pageContext.request.contextPath}/ingredientes?accion=eliminar&id=${ingrediente.idIngrediente}" 
                               class="btn btn-danger"
                               onclick="return confirm('¿Está seguro de eliminar este ingrediente?')">🗑️ Eliminar</a>
                            <a href="${pageContext.request.contextPath}/ingredientes?accion=listar" 
                               class="btn btn-secondary">◀️ Volver</a>
                        </div>
                    </div>
                </c:if>
                
                <c:if test="${empty ingrediente}">
                    <div class="alert alert-danger">
                        ❌ No se encontró el ingrediente solicitado
                    </div>
                    <a href="${pageContext.request.contextPath}/ingredientes?accion=listar" class="btn btn-primary">
                        ◀️ Volver a la lista
                    </a>
                </c:if>
            </div>
        </main>

        <footer>
            <p>© 2025 Sabor Paisa - Sistema de Gestión de Ingredientes con JPA</p>
        </footer>
    </div>
</body>
</html>

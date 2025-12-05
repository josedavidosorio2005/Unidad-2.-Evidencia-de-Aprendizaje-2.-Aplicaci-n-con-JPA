<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalle del Producto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>📋 Detalle del Producto</h1>
        </header>
        
        <c:if test="${not empty error}">
            <div class="alert alert-error">
                ✗ ${error}
            </div>
        </c:if>
        
        <c:if test="${not empty producto}">
            <div class="detail-container">
                <!-- Cabecera del producto -->
                <div class="detail-header">
                    <h2>${producto.nombre}</h2>
                    <span class="badge ${producto.activo ? 'badge-success' : 'badge-danger'}">
                        ${producto.activo ? '✓ Activo' : '✗ Inactivo'}
                    </span>
                </div>
                
                <!-- Información principal -->
                <div class="detail-section">
                    <h3>Información General</h3>
                    <div class="detail-grid">
                        <div class="detail-item">
                            <span class="detail-label">ID:</span>
                            <span class="detail-value">${producto.id}</span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Código:</span>
                            <span class="detail-value badge badge-code">${producto.codigo}</span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Nombre:</span>
                            <span class="detail-value"><strong>${producto.nombre}</strong></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Categoría:</span>
                            <span class="detail-value">${producto.categoria}</span>
                        </div>
                    </div>
                </div>
                
                <!-- Descripción -->
                <div class="detail-section">
                    <h3>Descripción</h3>
                    <p class="detail-description">
                        <c:choose>
                            <c:when test="${not empty producto.descripcion}">
                                ${producto.descripcion}
                            </c:when>
                            <c:otherwise>
                                <span class="text-muted">Sin descripción disponible</span>
                            </c:otherwise>
                        </c:choose>
                    </p>
                </div>
                
                <!-- Información financiera y stock -->
                <div class="detail-section">
                    <h3>Inventario y Precio</h3>
                    <div class="detail-grid">
                        <div class="detail-item highlight">
                            <span class="detail-label">Precio:</span>
                            <span class="detail-value precio-destacado">
                                <fmt:formatNumber value="${producto.precio}" type="currency" currencySymbol="$"/>
                            </span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Stock Disponible:</span>
                            <span class="detail-value">
                                <span class="badge ${producto.stock > 10 ? 'badge-success' : producto.stock > 0 ? 'badge-warning' : 'badge-danger'}">
                                    ${producto.stock} unidades
                                </span>
                            </span>
                        </div>
                    </div>
                </div>
                
                <!-- Información de auditoría -->
                <div class="detail-section">
                    <h3>Información de Registro</h3>
                    <div class="detail-grid">
                        <div class="detail-item">
                            <span class="detail-label">Fecha de Creación:</span>
                            <span class="detail-value">
                                <fmt:formatDate value="${producto.fechaCreacion}" pattern="dd/MM/yyyy HH:mm:ss"/>
                            </span>
                        </div>
                        <c:if test="${not empty producto.fechaModificacion}">
                            <div class="detail-item">
                                <span class="detail-label">Última Modificación:</span>
                                <span class="detail-value">
                                    <fmt:formatDate value="${producto.fechaModificacion}" pattern="dd/MM/yyyy HH:mm:ss"/>
                                </span>
                            </div>
                        </c:if>
                    </div>
                </div>
                
                <!-- Acciones -->
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/productos?accion=editar&id=${producto.id}" class="btn btn-primary">
                        ✏️ Editar Producto
                    </a>
                    <a href="${pageContext.request.contextPath}/productos?accion=eliminar&id=${producto.id}" 
                       class="btn btn-danger"
                       onclick="return confirm('¿Está seguro de eliminar este producto?')">
                        🗑️ Eliminar Producto
                    </a>
                    <a href="${pageContext.request.contextPath}/productos?accion=listar" class="btn btn-secondary">
                        ← Volver a la Lista
                    </a>
                </div>
            </div>
        </c:if>
    </div>
</body>
</html>

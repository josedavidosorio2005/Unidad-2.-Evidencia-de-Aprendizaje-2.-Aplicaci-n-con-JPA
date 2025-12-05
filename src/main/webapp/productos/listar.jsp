<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lista de Productos</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>📦 Gestión de Productos</h1>
            <p class="subtitle">Sistema de Inventario con JPA</p>
        </header>
        
        <!-- Mensajes de éxito o error -->
        <c:if test="${not empty mensaje}">
            <div class="alert alert-success">
                ✓ ${mensaje}
            </div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="alert alert-error">
                ✗ ${error}
            </div>
        </c:if>
        
        <!-- Barra de acciones -->
        <div class="action-bar">
            <a href="${pageContext.request.contextPath}/productos?accion=nuevo" class="btn btn-success">
                ➕ Nuevo Producto
            </a>
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">
                🏠 Inicio
            </a>
            <span class="badge">Total: ${totalProductos} productos</span>
        </div>
        
        <!-- Tabla de productos -->
        <div class="table-container">
            <c:choose>
                <c:when test="${empty productos}">
                    <div class="empty-state">
                        <h3>📭 No hay productos registrados</h3>
                        <p>Comienza agregando tu primer producto al inventario.</p>
                        <a href="${pageContext.request.contextPath}/productos?accion=nuevo" class="btn btn-primary">
                            Crear Primer Producto
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Código</th>
                                <th>Nombre</th>
                                <th>Descripción</th>
                                <th>Precio</th>
                                <th>Stock</th>
                                <th>Categoría</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="producto" items="${productos}">
                                <tr>
                                    <td>${producto.id}</td>
                                    <td><span class="badge badge-code">${producto.codigo}</span></td>
                                    <td><strong>${producto.nombre}</strong></td>
                                    <td class="descripcion-cell">
                                        <c:choose>
                                            <c:when test="${not empty producto.descripcion}">
                                                ${producto.descripcion}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Sin descripción</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="precio-cell">
                                        <fmt:formatNumber value="${producto.precio}" type="currency" currencySymbol="$"/>
                                    </td>
                                    <td>
                                        <span class="badge ${producto.stock > 10 ? 'badge-success' : producto.stock > 0 ? 'badge-warning' : 'badge-danger'}">
                                            ${producto.stock}
                                        </span>
                                    </td>
                                    <td>${producto.categoria}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${producto.activo}">
                                                <span class="badge badge-success">✓ Activo</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-danger">✗ Inactivo</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="action-buttons">
                                        <a href="${pageContext.request.contextPath}/productos?accion=ver&id=${producto.id}" 
                                           class="btn-icon btn-info" title="Ver detalles">
                                            👁️
                                        </a>
                                        <a href="${pageContext.request.contextPath}/productos?accion=editar&id=${producto.id}" 
                                           class="btn-icon btn-warning" title="Editar">
                                            ✏️
                                        </a>
                                        <a href="${pageContext.request.contextPath}/productos?accion=eliminar&id=${producto.id}" 
                                           class="btn-icon btn-danger" 
                                           title="Eliminar"
                                           onclick="return confirm('¿Está seguro de eliminar el producto ${producto.nombre}?')">
                                            🗑️
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>

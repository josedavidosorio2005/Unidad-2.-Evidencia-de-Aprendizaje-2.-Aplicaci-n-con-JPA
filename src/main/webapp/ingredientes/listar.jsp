<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lista de Ingredientes - Sabor Paisa</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🥘 Gestión de Ingredientes - Sabor Paisa</h1>
            <nav>
                <a href="${pageContext.request.contextPath}/">🏠 Inicio</a>
                <a href="${pageContext.request.contextPath}/ingredientes?accion=listar" class="active">📋 Ingredientes</a>
            </nav>
        </header>

        <main>
            <div class="toolbar">
                <h2>📋 Lista de Ingredientes</h2>
                <a href="${pageContext.request.contextPath}/ingredientes?accion=nuevo" class="btn btn-primary">
                    ➕ Nuevo Ingrediente
                </a>
            </div>

            <c:if test="${param.mensaje == 'creado'}">
                <div class="alert alert-success">
                    ✅ Ingrediente creado exitosamente
                </div>
            </c:if>
            <c:if test="${param.mensaje == 'actualizado'}">
                <div class="alert alert-success">
                    ✅ Ingrediente actualizado exitosamente
                </div>
            </c:if>
            <c:if test="${param.mensaje == 'eliminado'}">
                <div class="alert alert-success">
                    ✅ Ingrediente eliminado exitosamente
                </div>
            </c:if>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Unidad</th>
                            <th>Inventario</th>
                            <th>Mínimo</th>
                            <th>Máximo</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="ingrediente" items="${ingredientes}">
                            <tr>
                                <td>${ingrediente.idIngrediente}</td>
                                <td>${ingrediente.nombre}</td>
                                <td>${ingrediente.unidadMedida}</td>
                                <td><fmt:formatNumber value="${ingrediente.cantidadInventario}" pattern="#,##0.00"/></td>
                                <td><fmt:formatNumber value="${ingrediente.cantidadMinima}" pattern="#,##0.00"/></td>
                                <td><fmt:formatNumber value="${ingrediente.cantidadMaxima}" pattern="#,##0.00"/></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${ingrediente.bajoStock}">
                                            <span class="badge badge-danger">⚠️ Bajo Stock</span>
                                        </c:when>
                                        <c:when test="${ingrediente.stockAdecuado}">
                                            <span class="badge badge-success">✅ Normal</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-warning">📦 Alto Stock</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="actions">
                                    <a href="${pageContext.request.contextPath}/ingredientes?accion=ver&id=${ingrediente.idIngrediente}" 
                                       class="btn btn-info" title="Ver detalles">👁️</a>
                                    <a href="${pageContext.request.contextPath}/ingredientes?accion=editar&id=${ingrediente.idIngrediente}" 
                                       class="btn btn-warning" title="Editar">✏️</a>
                                    <a href="${pageContext.request.contextPath}/ingredientes?accion=eliminar&id=${ingrediente.idIngrediente}" 
                                       class="btn btn-danger" title="Eliminar"
                                       onclick="return confirm('¿Está seguro de eliminar este ingrediente?')">🗑️</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty ingredientes}">
                            <tr>
                                <td colspan="8" class="text-center">
                                    <p>📭 No hay ingredientes registrados</p>
                                    <a href="${pageContext.request.contextPath}/ingredientes?accion=nuevo" class="btn btn-primary">
                                        ➕ Crear el primer ingrediente
                                    </a>
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </main>

        <footer>
            <p>© 2025 Sabor Paisa - Sistema de Gestión de Ingredientes con JPA</p>
        </footer>
    </div>
</body>
</html>

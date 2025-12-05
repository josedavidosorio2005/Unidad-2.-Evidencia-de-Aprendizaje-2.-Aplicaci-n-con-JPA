<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Sistema de Productos</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
    <div class="container">
        <div class="error-container">
            <h1>⚠️ Error</h1>
            <p class="error-message">${error}</p>
            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/productos?accion=listar" class="btn btn-primary">
                    ← Volver a la Lista
                </a>
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">
                    🏠 Ir al Inicio
                </a>
            </div>
        </div>
    </div>
</body>
</html>

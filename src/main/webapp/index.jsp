<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de Gestión de Productos - JPA</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 60px;
            max-width: 600px;
            width: 100%;
            text-align: center;
        }
        
        h1 {
            color: #667eea;
            font-size: 2.5em;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
        }
        
        .subtitle {
            color: #666;
            font-size: 1.2em;
            margin-bottom: 40px;
        }
        
        .btn-container {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        
        .btn {
            padding: 18px 40px;
            font-size: 1.1em;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
            font-weight: 600;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
        }
        
        .btn-secondary {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
        }
        
        .btn-secondary:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(245, 87, 108, 0.4);
        }
        
        .features {
            margin-top: 40px;
            text-align: left;
            background: #f8f9fa;
            padding: 30px;
            border-radius: 15px;
        }
        
        .features h3 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 1.3em;
        }
        
        .features ul {
            list-style: none;
            padding-left: 0;
        }
        
        .features li {
            padding: 10px 0;
            color: #555;
            font-size: 1em;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .features li:last-child {
            border-bottom: none;
        }
        
        .features li:before {
            content: "✓ ";
            color: #667eea;
            font-weight: bold;
            margin-right: 10px;
        }
        
        .footer {
            margin-top: 30px;
            color: #999;
            font-size: 0.9em;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🥘 Sistema de Gestión - Sabor Paisa</h1>
        <p class="subtitle">Aplicación Web con Java Persistence API (JPA)</p>
        
        <div class="btn-container">
            <a href="${pageContext.request.contextPath}/ingredientes?accion=listar" class="btn btn-primary">
                🥗 Gestionar Ingredientes
            </a>
            <a href="${pageContext.request.contextPath}/productos?accion=listar" class="btn btn-secondary">
                📦 Gestionar Productos
            </a>
        </div>
        
        <div class="features">
            <h3>Funcionalidades CRUD Disponibles:</h3>
            <ul>
                <li><strong>CREATE (INSERT):</strong> Agregar nuevos registros al sistema</li>
                <li><strong>READ (SELECT):</strong> Consultar y visualizar registros existentes</li>
                <li><strong>UPDATE:</strong> Modificar información de registros</li>
                <li><strong>DELETE:</strong> Eliminar registros del sistema</li>
            </ul>
        </div>
        
        <div class="features">
            <h3>Tecnologías Utilizadas:</h3>
            <ul>
                <li><strong>JPA:</strong> Java Persistence API para mapeo objeto-relacional</li>
                <li><strong>EJB:</strong> Enterprise JavaBeans (Session Beans - Facade)</li>
                <li><strong>Servlets:</strong> Controladores para peticiones HTTP</li>
                <li><strong>JSP + JSTL:</strong> Vistas dinámicas con estilos CSS</li>
                <li><strong>PostgreSQL:</strong> Base de datos relacional</li>
            </ul>
        </div>
        
        <div class="footer">
            <p>Evidencia de Aprendizaje 2 - Unidad 2</p>
            <p>Java EE | JPA | EJB | Servlets | JSP | PostgreSQL</p>
        </div>
    </div>
</body>
</html>

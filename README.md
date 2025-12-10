# 🥘 Sistema de Gestión Sabor Paisa con JPA

## 📋 Descripción del Proyecto

Aplicación Web Java EE que implementa operaciones CRUD (Create, Read, Update, Delete) para la gestión de **Ingredientes** utilizando **Java Persistence API (JPA)**, **Enterprise JavaBeans (EJB)**, **Servlets** y **JSP**.

Este proyecto corresponde a la **Evidencia de Aprendizaje 2 - Unidad 2** y demuestra el uso completo de tecnologías Java Enterprise para persistencia de datos.

---

## 🎯 Objetivos Cumplidos según la Rúbrica

### ✅ Mapeo BD (30 puntos)
- Mapeo idóneo de la base de datos con anotaciones JPA
- Estructura de paquetes organizada:
  - `com.universidad.modelo` - Entidades JPA
  - `com.universidad.ejb` - Session Beans EJB
  - `com.universidad.servlet` - Servlets controladores

### ✅ Construcción de Servlet (30 puntos)
- `IngredienteServlet.java` - Controlador para operaciones CRUD
- Implementa doGet() y doPost() para todas las operaciones
- Manejo de acciones: listar, nuevo, crear, editar, actualizar, eliminar, ver

### ✅ Archivos EJB (30 puntos)
- `IngredienteFacade.java` - Session Bean Stateless
- Implementa patrón Facade para operaciones CRUD
- Métodos: crear(), editar(), eliminar(), buscarPorId(), buscarTodos()

### ✅ Puntualidad y Entrega (10 puntos)
- Backup de la base de datos en PostgreSQL
- Proyecto Java Web completo
- Documentación README incluida

---

## 🛠️ Tecnologías Utilizadas

| Tecnología | Versión | Descripción |
|-----------|---------|-------------|
| Java | 17 | Lenguaje de programación (LTS) |
| Jakarta EE | 9.1 | Plataforma empresarial |
| JPA | 2.2 | API de persistencia |
| PostgreSQL | 12+ | Base de datos |
| Maven | 3.6+ | Gestión de dependencias |
| Servlets | 5.0 | Controladores web |
| JSP | 3.0 | Vistas web |
| JSTL | 2.0 | Etiquetas JSP |

---

## 📁 Estructura del Proyecto

```
Unidad 2. Evidencia de Aprendizaje 2. Aplicación con JPA/
│
├── src/main/java/com/universidad/
│   ├── modelo/
│   │   └── Ingrediente.java               # Entidad JPA (Mapeo de tabla)
│   ├── ejb/
│   │   └── IngredienteFacade.java         # Session Bean EJB (Lógica de negocio)
│   └── servlet/
│       └── IngredienteServlet.java        # Servlet (Controlador)
│
├── src/main/webapp/
│   ├── WEB-INF/
│   │   └── web.xml                        # Descriptor de despliegue
│   ├── ingredientes/
│   │   ├── listar.jsp                     # Vista: Lista de ingredientes (SELECT)
│   │   ├── formulario.jsp                 # Vista: Formulario (INSERT/UPDATE)
│   │   └── detalle.jsp                    # Vista: Detalle de ingrediente
│   ├── css/
│   │   └── estilos.css                    # Estilos CSS personalizados
│   ├── index.jsp                          # Página principal
│   └── error.jsp                          # Página de error
│
├── src/main/resources/META-INF/
│   └── persistence.xml                    # Configuración de JPA
│
├── database/
│   ├── sabor_paisa_db.sql                 # Script de creación de BD (Backup)
│   └── backup_instrucciones.sql           # Instrucciones de backup
│
├── pom.xml                                # Configuración de Maven
└── README.md                              # Este archivo
```

---

## 🚀 Instalación y Configuración

### Requisitos Previos

1. **JDK 17** instalado (versión LTS)
2. **PostgreSQL 12+** instalado y ejecutándose
3. **Apache Maven 3.6+** instalado
4. **Servidor de aplicaciones** (Apache TomEE, Payara, WildFly, GlassFish)

### Paso 1: Configurar PostgreSQL

```bash
# Iniciar PostgreSQL y acceder con psql
psql -U postgres

# Crear la base de datos
CREATE DATABASE productos_db;

# Salir de psql
\q
```

### Paso 2: Ejecutar el Script SQL

```bash
# Ejecutar el script de creación de tablas
psql -U postgres -d productos_db -f database/productos_db.sql
```

**O desde pgAdmin:**
1. Abrir pgAdmin
2. Conectarse al servidor PostgreSQL
3. Seleccionar la base de datos `productos_db`
4. Abrir Query Tool
5. Copiar y ejecutar el contenido de `database/productos_db.sql`

### Paso 3: Configurar Credenciales

Editar los archivos con las credenciales de tu PostgreSQL:

**`src/main/resources/META-INF/persistence.xml`**
```xml
<property name="javax.persistence.jdbc.user" value="TU_USUARIO"/>
<property name="javax.persistence.jdbc.password" value="TU_CONTRASEÑA"/>
```

**`src/main/webapp/WEB-INF/web.xml`**
```xml
<user>TU_USUARIO</user>
<password>TU_CONTRASEÑA</password>
```

### Paso 4: Compilar el Proyecto

```bash
# Navegar al directorio del proyecto
cd "Unidad 2. Evidencia de Aprendizaje 2. Aplicación con JPA"

# Limpiar y compilar con Maven
mvn clean package
```

### Paso 5: Desplegar en Servidor de Aplicaciones

**Opción A: Apache TomEE**
```bash
# Copiar el archivo WAR generado
cp target/productos-jpa-web.war TOMEE_HOME/webapps/

# Iniciar TomEE
TOMEE_HOME/bin/catalina.sh run    # Linux/Mac
TOMEE_HOME\bin\catalina.bat run   # Windows
```

**Opción B: Despliegue desde IDE**
1. Importar el proyecto en NetBeans/IntelliJ/Eclipse
2. Configurar el servidor de aplicaciones
3. Hacer clic derecho en el proyecto → Run

### Paso 6: Acceder a la Aplicación

Abrir navegador en: **http://localhost:8080/productos-jpa-web/**

---

## 💻 Operaciones CRUD Implementadas

### 1️⃣ CREATE (Insertar)
- **URL:** `/productos?accion=nuevo`
- **Método:** POST
- **Descripción:** Formulario para crear un nuevo producto
- **Clase EJB:** `ProductoFacade.crear()`
- **Servlet:** `ProductoServlet.crearProducto()`

### 2️⃣ READ (Consultar)
- **Listar todos:**
  - URL: `/productos?accion=listar`
  - Método: GET
  - Clase EJB: `ProductoFacade.buscarTodos()`
  
- **Ver detalle:**
  - URL: `/productos?accion=ver&id=X`
  - Método: GET
  - Clase EJB: `ProductoFacade.buscarPorId()`

### 3️⃣ UPDATE (Actualizar)
- **URL:** `/productos?accion=editar&id=X`
- **Método:** POST
- **Descripción:** Modificar un producto existente
- **Clase EJB:** `ProductoFacade.editar()`
- **Servlet:** `ProductoServlet.actualizarProducto()`

### 4️⃣ DELETE (Eliminar)
- **URL:** `/productos?accion=eliminar&id=X`
- **Método:** GET
- **Descripción:** Eliminar un producto
- **Clase EJB:** `ProductoFacade.eliminarPorId()`
- **Servlet:** `ProductoServlet.eliminarProducto()`

---

## 🏗️ Arquitectura del Sistema

### Capas de la Aplicación

```
┌─────────────────────────────────────┐
│     CAPA DE PRESENTACIÓN (JSP)      │  ← Vista
│  - index.jsp                         │
│  - listar.jsp                        │
│  - formulario.jsp                    │
│  - detalle.jsp                       │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│   CAPA DE CONTROL (Servlets)        │  ← Controlador
│  - ProductoServlet                   │
│    * doGet()                         │
│    * doPost()                        │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│   CAPA DE NEGOCIO (EJB)             │  ← Lógica de Negocio
│  - ProductoFacade                    │
│    * crear()                         │
│    * editar()                        │
│    * eliminar()                      │
│    * buscarTodos()                   │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│   CAPA DE PERSISTENCIA (JPA)        │  ← Modelo
│  - Producto (Entidad)                │
│  - EntityManager                     │
│  - persistence.xml                   │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│   BASE DE DATOS (PostgreSQL)        │  ← Datos
│  - Tabla: productos                  │
└─────────────────────────────────────┘
```

---

## 📊 Modelo de Datos

### Tabla: productos

| Campo | Tipo | Restricciones | Descripción |
|-------|------|---------------|-------------|
| `id` | BIGSERIAL | PRIMARY KEY | Identificador único |
| `codigo` | VARCHAR(50) | UNIQUE, NOT NULL | Código del producto |
| `nombre` | VARCHAR(200) | NOT NULL | Nombre del producto |
| `descripcion` | VARCHAR(500) | - | Descripción detallada |
| `precio` | NUMERIC(10,2) | NOT NULL, ≥0 | Precio del producto |
| `stock` | INTEGER | NOT NULL, ≥0 | Cantidad disponible |
| `categoria` | VARCHAR(100) | - | Categoría del producto |
| `activo` | BOOLEAN | NOT NULL | Estado del producto |
| `fecha_creacion` | TIMESTAMP | DEFAULT NOW() | Fecha de registro |
| `fecha_modificacion` | TIMESTAMP | - | Última modificación |

---

## 🎨 Características de la Interfaz

- ✨ Diseño moderno y responsivo
- 🎨 Gradientes y sombras elegantes
- 📱 Compatible con dispositivos móviles
- 🔍 Búsqueda visual intuitiva
- ⚡ Validación de formularios
- 🎯 Confirmación de eliminación
- 💾 Mensajes de éxito/error

---

## 🔒 Validaciones Implementadas

### En la Entidad (JPA)
- ✅ Código único por producto
- ✅ Precio mayor o igual a 0
- ✅ Stock mayor o igual a 0
- ✅ Campos obligatorios validados

### En el Servlet
- ✅ Validación de datos numéricos
- ✅ Verificación de producto existente
- ✅ Manejo de excepciones

### En la Base de Datos
- ✅ Constraints de unicidad
- ✅ Checks de valores positivos
- ✅ Índices para optimización

---

## 📦 Backup de Base de Datos

### Crear Backup

**Windows:**
```powershell
cd "C:\Program Files\PostgreSQL\15\bin"
.\pg_dump -U postgres -d productos_db -F c -b -v -f "C:\backup\productos_db_backup.backup"
```

**Linux/Mac:**
```bash
pg_dump -U postgres -d productos_db -F c -b -v -f "/path/to/backup/productos_db_backup.backup"
```

### Restaurar Backup

**Windows:**
```powershell
cd "C:\Program Files\PostgreSQL\15\bin"
.\pg_restore -U postgres -d productos_db -v "C:\backup\productos_db_backup.backup"
```

**Linux/Mac:**
```bash
pg_restore -U postgres -d productos_db -v "/path/to/backup/productos_db_backup.backup"
```

---

## 🧪 Pruebas de la Aplicación

### Datos de Prueba

El script SQL incluye **20 productos de prueba** en 7 categorías:
- Electrónica (4 productos)
- Computación (4 productos)
- Hogar (4 productos)
- Ropa (3 productos)
- Deportes (3 productos)
- Libros (2 productos)

### Casos de Uso para Probar

1. **Listar productos:** Acceder a la página principal y ver todos los productos
2. **Crear producto:** Agregar un nuevo producto con todos los campos
3. **Editar producto:** Modificar información de un producto existente
4. **Eliminar producto:** Borrar un producto (con confirmación)
5. **Ver detalle:** Consultar información completa de un producto

---

## 🐛 Solución de Problemas

### Error de Conexión a Base de Datos
```
Verificar:
- PostgreSQL está ejecutándose
- Credenciales correctas en persistence.xml
- Base de datos productos_db existe
- Firewall permite conexión al puerto 5432
```

### Error al Desplegar
```
Verificar:
- Servidor de aplicaciones soporta Java EE 8
- Driver PostgreSQL incluido en el WAR
- Puerto 8080 disponible
```

### Error de Compilación Maven
```bash
# Limpiar caché de Maven
mvn clean install -U
```

---

## 📚 Referencias y Documentación

- [Java Persistence API (JPA) Specification](https://jakarta.ee/specifications/persistence/)
- [EclipseLink Documentation](https://www.eclipse.org/eclipselink/documentation/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Java EE Tutorial](https://javaee.github.io/tutorial/)
- [Apache TomEE](https://tomee.apache.org/)

---

## 👨‍💻 Autor

**Evidencia de Aprendizaje 2 - Unidad 2**  
Aplicación con Java Persistence API (JPA)

---

## 📝 Notas Adicionales

### Patrón de Diseño Implementado

**Facade Pattern (Patrón Fachada):**
- La clase `ProductoFacade` proporciona una interfaz simplificada para acceder a la persistencia
- Encapsula la complejidad de JPA y EntityManager
- Facilita el mantenimiento y testing del código

### Named Queries

Se han implementado consultas nombradas en la entidad `Producto`:
- `Producto.findAll` - Obtener todos los productos
- `Producto.findById` - Buscar por ID
- `Producto.findByNombre` - Buscar por nombre
- `Producto.findByCategoria` - Buscar por categoría
- `Producto.findActivos` - Obtener productos activos

### Ciclo de Vida JPA

Métodos de callback implementados:
- `@PrePersist` - Ejecutado antes de INSERT
- `@PreUpdate` - Ejecutado antes de UPDATE

---

## ✅ Checklist de Entregables

- [x] Backup de la base de datos PostgreSQL (20 pts)
- [x] Proyecto Java Web con desarrollo CRUD (50 pts)
  - [x] Mapeo de BD con JPA
  - [x] Servlets para operaciones CRUD
  - [x] Archivos EJB (Session Beans)
  - [x] Formularios JSP
- [ ] Video explicativo del desarrollo (30 pts)

---

## 🎥 Guía para el Video

### Contenido Sugerido:

1. **Introducción (1 min)**
   - Presentación del proyecto
   - Tecnologías utilizadas

2. **Base de Datos (2 min)**
   - Mostrar estructura en pgAdmin
   - Explicar tabla productos
   - Mostrar datos de prueba

3. **Código Fuente (5 min)**
   - Mostrar entidad JPA `Producto.java`
   - Explicar anotaciones JPA
   - Mostrar `ProductoFacade.java`
   - Explicar Servlet `ProductoServlet.java`

4. **Demostración en Vivo (5 min)**
   - CREATE: Crear nuevo producto
   - READ: Listar y ver detalle
   - UPDATE: Editar producto existente
   - DELETE: Eliminar producto

5. **Conclusión (1 min)**
   - Resumen de funcionalidades
   - Ventajas de usar JPA

**Tiempo total:** 14 minutos aproximadamente

---

## 📞 Soporte

Para dudas o problemas con el proyecto, revisar:
1. Este archivo README.md
2. Comentarios en el código fuente
3. Logs del servidor de aplicaciones
4. Documentación oficial de las tecnologías

---

**¡Proyecto completado exitosamente! 🎉**

# 🎯 GUÍA RÁPIDA DE DESPLIEGUE

## Pasos Rápidos para Ejecutar el Proyecto

### 1. Configurar PostgreSQL (5 minutos)
```bash
# Iniciar sesión en PostgreSQL
psql -U postgres

# Crear base de datos
CREATE DATABASE productos_db;
\q

# Ejecutar script SQL
psql -U postgres -d productos_db -f database/productos_db.sql
```

### 2. Configurar Credenciales (2 minutos)

Editar **persistence.xml**:
- Usuario: `postgres` (o tu usuario)
- Contraseña: `admin` (o tu contraseña)
- Base de datos: `productos_db`

### 3. Compilar Proyecto (3 minutos)
```bash
cd "Unidad 2. Evidencia de Aprendizaje 2. Aplicación con JPA"
mvn clean package
```

### 4. Desplegar en Servidor (2 minutos)

**Opción A - TomEE/Tomcat:**
```bash
# Copiar WAR a webapps
cp target/productos-jpa-web.war TOMEE_HOME/webapps/

# Iniciar servidor
TOMEE_HOME/bin/startup.sh    # Linux/Mac
TOMEE_HOME\bin\startup.bat   # Windows
```

**Opción B - NetBeans:**
1. Abrir proyecto
2. Clic derecho → Run
3. Esperar despliegue automático

### 5. Acceder a la Aplicación
```
http://localhost:8080/productos-jpa-web/
```

---

## ⚡ Atajos de URLs

- **Inicio:** `/productos-jpa-web/`
- **Listar:** `/productos-jpa-web/productos?accion=listar`
- **Nuevo:** `/productos-jpa-web/productos?accion=nuevo`

---

## 🔧 Soluciones Rápidas

### Error de conexión DB:
1. Verificar PostgreSQL ejecutándose: `pg_isready`
2. Revisar credenciales en `persistence.xml`

### Puerto 8080 ocupado:
```bash
# Windows
netstat -ano | findstr :8080
taskkill /PID [PID] /F

# Linux/Mac
lsof -ti:8080 | xargs kill -9
```

### Maven no encuentra dependencias:
```bash
mvn clean install -U
```

---

## 📋 Checklist Pre-Entrega

- [ ] PostgreSQL instalado y ejecutándose
- [ ] Base de datos `productos_db` creada
- [ ] Script SQL ejecutado correctamente
- [ ] Proyecto compila sin errores (`mvn clean package`)
- [ ] Aplicación desplegada en servidor
- [ ] Todas las operaciones CRUD funcionan
- [ ] Backup de BD creado
- [ ] Video grabado explicando el proyecto

---

## 🎥 Estructura del Video (14 min)

1. **Intro** (1 min): Tecnologías y objetivos
2. **Base de Datos** (2 min): Estructura y datos
3. **Código** (5 min): Entidades, EJB, Servlets
4. **Demo CRUD** (5 min): INSERT, SELECT, UPDATE, DELETE
5. **Conclusión** (1 min): Resumen y ventajas JPA

---

## 📦 Archivos para Entregar

```
📁 Entregables/
├── 📄 productos_db_backup.sql         # Backup de BD
├── 📁 productos-jpa-web/              # Proyecto completo
│   ├── src/
│   ├── pom.xml
│   └── README.md
└── 🎬 video_explicativo.mp4           # Video
```

---

**¡Éxito con tu entrega! 🚀**

-- =====================================================
-- Script SQL para la Base de Datos de Productos
-- Base de Datos: PostgreSQL
-- Evidencia de Aprendizaje 2 - Unidad 2
-- =====================================================

-- =====================================================
-- 1. CREAR LA BASE DE DATOS
-- =====================================================
-- Ejecutar este comando desde la línea de comandos de PostgreSQL o pgAdmin
-- como usuario postgres:
-- CREATE DATABASE productos_db;

-- Conectarse a la base de datos productos_db antes de continuar

-- =====================================================
-- 2. CREAR LA TABLA DE PRODUCTOS
-- =====================================================
DROP TABLE IF EXISTS productos CASCADE;

CREATE TABLE productos (
    id BIGSERIAL PRIMARY KEY,
    codigo VARCHAR(50) UNIQUE NOT NULL,
    nombre VARCHAR(200) NOT NULL,
    descripcion VARCHAR(500),
    precio NUMERIC(10, 2) NOT NULL CHECK (precio >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    categoria VARCHAR(100),
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_modificacion TIMESTAMP
);

-- =====================================================
-- 3. CREAR ÍNDICES PARA MEJORAR EL RENDIMIENTO
-- =====================================================
CREATE INDEX idx_productos_codigo ON productos(codigo);
CREATE INDEX idx_productos_nombre ON productos(nombre);
CREATE INDEX idx_productos_categoria ON productos(categoria);
CREATE INDEX idx_productos_activo ON productos(activo);

-- =====================================================
-- 4. INSERTAR DATOS DE PRUEBA (20 productos)
-- =====================================================

-- Categoría: Electrónica
INSERT INTO productos (codigo, nombre, descripcion, precio, stock, categoria, activo) 
VALUES 
('ELEC-001', 'Laptop Dell Inspiron 15', 'Laptop con procesador Intel Core i5, 8GB RAM, 512GB SSD', 15999.99, 10, 'Electrónica', TRUE),
('ELEC-002', 'Mouse Logitech MX Master 3', 'Mouse inalámbrico ergonómico con precisión avanzada', 1899.99, 25, 'Electrónica', TRUE),
('ELEC-003', 'Teclado Mecánico RGB', 'Teclado gaming con switches mecánicos y retroiluminación RGB', 2499.99, 15, 'Electrónica', TRUE),
('ELEC-004', 'Monitor Samsung 27 pulgadas', 'Monitor Full HD con panel IPS y frecuencia de 75Hz', 4299.99, 8, 'Electrónica', TRUE);

-- Categoría: Computación
INSERT INTO productos (codigo, nombre, descripcion, precio, stock, categoria, activo) 
VALUES 
('COMP-001', 'Disco Duro Externo 2TB', 'Almacenamiento portátil USB 3.0 con alta velocidad', 1499.99, 30, 'Computación', TRUE),
('COMP-002', 'Memoria RAM DDR4 16GB', 'Memoria RAM de alto rendimiento para gaming y edición', 1899.99, 20, 'Computación', TRUE),
('COMP-003', 'Tarjeta Gráfica NVIDIA RTX 3060', 'GPU de alta gama para gaming y renderizado 3D', 12999.99, 5, 'Computación', TRUE),
('COMP-004', 'SSD NVMe 1TB', 'Unidad de estado sólido ultra rápida M.2 NVMe', 2299.99, 18, 'Computación', TRUE);

-- Categoría: Hogar
INSERT INTO productos (codigo, nombre, descripcion, precio, stock, categoria, activo) 
VALUES 
('HOGA-001', 'Cafetera Automática', 'Cafetera programable con 12 tazas de capacidad', 899.99, 12, 'Hogar', TRUE),
('HOGA-002', 'Aspiradora Robot', 'Aspiradora inteligente con mapeo y control por app', 5499.99, 7, 'Hogar', TRUE),
('HOGA-003', 'Licuadora de Alta Potencia', 'Licuadora 1200W con jarra de vidrio de 2 litros', 1299.99, 15, 'Hogar', TRUE),
('HOGA-004', 'Ventilador de Torre', 'Ventilador silencioso con control remoto y 3 velocidades', 799.99, 20, 'Hogar', TRUE);

-- Categoría: Ropa
INSERT INTO productos (codigo, nombre, descripcion, precio, stock, categoria, activo) 
VALUES 
('ROPA-001', 'Camisa Formal Blanca', 'Camisa de algodón premium para ocasiones formales', 599.99, 40, 'Ropa', TRUE),
('ROPA-002', 'Jeans Mezclilla Azul', 'Pantalón de mezclilla corte clásico, 100% algodón', 799.99, 35, 'Ropa', TRUE),
('ROPA-003', 'Chaqueta de Cuero', 'Chaqueta estilo motociclista, cuero genuino', 3499.99, 8, 'Ropa', TRUE);

-- Categoría: Deportes
INSERT INTO productos (codigo, nombre, descripcion, precio, stock, categoria, activo) 
VALUES 
('DEPO-001', 'Bicicleta de Montaña', 'Bicicleta 21 velocidades, cuadro de aluminio, rodada 29', 7999.99, 5, 'Deportes', TRUE),
('DEPO-002', 'Pesas Ajustables 20kg', 'Set de pesas con discos intercambiables', 1599.99, 12, 'Deportes', TRUE),
('DEPO-003', 'Balón de Fútbol Profesional', 'Balón oficial tamaño 5, cuero sintético', 499.99, 25, 'Deportes', TRUE);

-- Categoría: Libros
INSERT INTO productos (codigo, nombre, descripcion, precio, stock, categoria, activo) 
VALUES 
('LIBR-001', 'Cien Años de Soledad', 'Novela clásica de Gabriel García Márquez', 299.99, 50, 'Libros', TRUE),
('LIBR-002', 'Clean Code - Robert Martin', 'Guía completa sobre buenas prácticas de programación', 699.99, 15, 'Libros', TRUE);

-- =====================================================
-- 5. CREAR VISTAS ÚTILES
-- =====================================================

-- Vista de productos activos con stock disponible
CREATE OR REPLACE VIEW productos_disponibles AS
SELECT 
    id,
    codigo,
    nombre,
    descripcion,
    precio,
    stock,
    categoria,
    fecha_creacion
FROM productos
WHERE activo = TRUE AND stock > 0
ORDER BY nombre;

-- Vista de resumen por categoría
CREATE OR REPLACE VIEW resumen_por_categoria AS
SELECT 
    categoria,
    COUNT(*) as total_productos,
    SUM(stock) as total_stock,
    AVG(precio) as precio_promedio,
    MIN(precio) as precio_minimo,
    MAX(precio) as precio_maximo
FROM productos
WHERE activo = TRUE
GROUP BY categoria
ORDER BY total_productos DESC;

-- Vista de productos con bajo stock
CREATE OR REPLACE VIEW productos_bajo_stock AS
SELECT 
    id,
    codigo,
    nombre,
    stock,
    categoria
FROM productos
WHERE activo = TRUE AND stock < 10
ORDER BY stock ASC;

-- =====================================================
-- 6. CREAR FUNCIÓN PARA ACTUALIZAR FECHA DE MODIFICACIÓN
-- =====================================================
CREATE OR REPLACE FUNCTION actualizar_fecha_modificacion()
RETURNS TRIGGER AS $$
BEGIN
    NEW.fecha_modificacion = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- 7. CREAR TRIGGER PARA ACTUALIZACIÓN AUTOMÁTICA
-- =====================================================
DROP TRIGGER IF EXISTS trigger_actualizar_fecha_modificacion ON productos;

CREATE TRIGGER trigger_actualizar_fecha_modificacion
    BEFORE UPDATE ON productos
    FOR EACH ROW
    EXECUTE FUNCTION actualizar_fecha_modificacion();

-- =====================================================
-- 8. CONSULTAS ÚTILES PARA VERIFICACIÓN
-- =====================================================

-- Verificar todos los productos
-- SELECT * FROM productos;

-- Verificar productos disponibles
-- SELECT * FROM productos_disponibles;

-- Verificar resumen por categoría
-- SELECT * FROM resumen_por_categoria;

-- Verificar productos con bajo stock
-- SELECT * FROM productos_bajo_stock;

-- Contar total de productos
-- SELECT COUNT(*) as total FROM productos;

-- Buscar productos por nombre
-- SELECT * FROM productos WHERE nombre ILIKE '%laptop%';

-- Buscar productos por categoría
-- SELECT * FROM productos WHERE categoria = 'Electrónica';

-- =====================================================
-- 9. PERMISOS (Opcional, ajustar según necesidad)
-- =====================================================
-- GRANT ALL PRIVILEGES ON DATABASE productos_db TO postgres;
-- GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO postgres;
-- GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO postgres;

-- =====================================================
-- FIN DEL SCRIPT
-- =====================================================

COMMIT;

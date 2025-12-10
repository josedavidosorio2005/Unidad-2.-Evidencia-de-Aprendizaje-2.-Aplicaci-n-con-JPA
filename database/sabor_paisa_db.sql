-- =====================================================
-- Script SQL para la Base de Datos Sabor Paisa
-- Base de Datos: PostgreSQL
-- Evidencia de Aprendizaje 2 - Unidad 2
-- Aplicación con JPA - Gestión de Ingredientes
-- =====================================================

-- =====================================================
-- 1. CREAR LA BASE DE DATOS
-- =====================================================
-- Ejecutar este comando desde la línea de comandos de PostgreSQL o pgAdmin
-- como usuario postgres:
-- CREATE DATABASE sabor_paisa_db;

-- Conectarse a la base de datos sabor_paisa_db antes de continuar

-- =====================================================
-- 2. CREAR LA TABLA DE INGREDIENTES
-- =====================================================
DROP TABLE IF EXISTS ingrediente CASCADE;

CREATE TABLE ingrediente (
    id_ingrediente BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    unidad_medida VARCHAR(50) NOT NULL,
    cantidad_inventario NUMERIC(10, 2) NOT NULL DEFAULT 0.00 CHECK (cantidad_inventario >= 0),
    cantidad_minima NUMERIC(10, 2) NOT NULL DEFAULT 0.00 CHECK (cantidad_minima >= 0),
    cantidad_maxima NUMERIC(10, 2) NOT NULL DEFAULT 0.00 CHECK (cantidad_maxima >= 0),
    CONSTRAINT chk_cantidades CHECK (cantidad_minima <= cantidad_maxima)
);

-- Comentarios descriptivos de la tabla
COMMENT ON TABLE ingrediente IS 'Tabla para almacenar los ingredientes del restaurante Sabor Paisa';
COMMENT ON COLUMN ingrediente.id_ingrediente IS 'Identificador único del ingrediente';
COMMENT ON COLUMN ingrediente.nombre IS 'Nombre del ingrediente';
COMMENT ON COLUMN ingrediente.unidad_medida IS 'Unidad de medida (kg, g, L, mL, unidad, paquete, caja)';
COMMENT ON COLUMN ingrediente.cantidad_inventario IS 'Cantidad actual en inventario';
COMMENT ON COLUMN ingrediente.cantidad_minima IS 'Cantidad mínima requerida (alerta de stock bajo)';
COMMENT ON COLUMN ingrediente.cantidad_maxima IS 'Cantidad máxima permitida en inventario';

-- =====================================================
-- 3. CREAR ÍNDICES PARA MEJORAR EL RENDIMIENTO
-- =====================================================
CREATE INDEX idx_ingrediente_nombre ON ingrediente(nombre);
CREATE INDEX idx_ingrediente_unidad ON ingrediente(unidad_medida);

-- =====================================================
-- 4. INSERTAR DATOS DE PRUEBA (15 ingredientes)
-- =====================================================

-- Ingredientes básicos de cocina colombiana
INSERT INTO ingrediente (nombre, unidad_medida, cantidad_inventario, cantidad_minima, cantidad_maxima) 
VALUES 
-- Carnes y proteínas
('Carne de res molida', 'kg', 25.00, 10.00, 50.00),
('Pollo entero', 'kg', 30.00, 15.00, 60.00),
('Chorizo antioqueño', 'kg', 15.00, 5.00, 30.00),
('Chicharrón de cerdo', 'kg', 10.00, 5.00, 25.00),
('Huevos de gallina', 'unidad', 150.00, 50.00, 300.00),

-- Granos y carbohidratos
('Arroz blanco', 'kg', 80.00, 30.00, 150.00),
('Frijoles rojos', 'kg', 40.00, 15.00, 80.00),
('Plátano maduro', 'unidad', 60.00, 20.00, 100.00),
('Papa criolla', 'kg', 35.00, 10.00, 60.00),
('Arepa blanca', 'unidad', 100.00, 40.00, 200.00),

-- Vegetales y condimentos
('Cebolla cabezona', 'kg', 20.00, 8.00, 40.00),
('Tomate chonto', 'kg', 25.00, 10.00, 50.00),
('Aguacate Hass', 'unidad', 40.00, 15.00, 80.00),
('Ajo fresco', 'kg', 3.00, 1.00, 8.00),
('Cilantro fresco', 'paquete', 30.00, 10.00, 50.00),

-- Lácteos y otros
('Queso campesino', 'kg', 12.00, 5.00, 25.00),
('Hogao preparado', 'kg', 8.00, 3.00, 15.00),
('Aceite vegetal', 'L', 20.00, 8.00, 40.00),
('Sal refinada', 'kg', 10.00, 3.00, 20.00),
('Comino molido', 'kg', 2.00, 0.50, 5.00);

-- =====================================================
-- 5. CREAR VISTAS ÚTILES
-- =====================================================

-- Vista de ingredientes con stock bajo
CREATE OR REPLACE VIEW ingredientes_bajo_stock AS
SELECT 
    id_ingrediente,
    nombre,
    unidad_medida,
    cantidad_inventario,
    cantidad_minima,
    (cantidad_minima - cantidad_inventario) AS cantidad_faltante
FROM ingrediente
WHERE cantidad_inventario < cantidad_minima
ORDER BY cantidad_faltante DESC;

-- Vista de ingredientes con stock alto (por encima del máximo)
CREATE OR REPLACE VIEW ingredientes_exceso_stock AS
SELECT 
    id_ingrediente,
    nombre,
    unidad_medida,
    cantidad_inventario,
    cantidad_maxima,
    (cantidad_inventario - cantidad_maxima) AS exceso
FROM ingrediente
WHERE cantidad_inventario > cantidad_maxima
ORDER BY exceso DESC;

-- Vista de resumen de inventario
CREATE OR REPLACE VIEW resumen_inventario AS
SELECT 
    unidad_medida,
    COUNT(*) AS total_ingredientes,
    SUM(cantidad_inventario) AS cantidad_total,
    AVG(cantidad_inventario) AS cantidad_promedio
FROM ingrediente
GROUP BY unidad_medida
ORDER BY total_ingredientes DESC;

-- =====================================================
-- 6. CONSULTAS ÚTILES PARA VERIFICACIÓN
-- =====================================================

-- Verificar todos los ingredientes
-- SELECT * FROM ingrediente ORDER BY id_ingrediente;

-- Verificar ingredientes con stock bajo
-- SELECT * FROM ingredientes_bajo_stock;

-- Contar total de ingredientes
-- SELECT COUNT(*) AS total FROM ingrediente;

-- Buscar ingredientes por nombre
-- SELECT * FROM ingrediente WHERE nombre ILIKE '%carne%';

-- =====================================================
-- 7. INSTRUCCIONES PARA EL BACKUP
-- =====================================================
-- 
-- Para realizar el backup desde la línea de comandos de PostgreSQL:
-- 
-- Windows:
-- cd "C:\Program Files\PostgreSQL\15\bin"
-- pg_dump -U postgres -d sabor_paisa_db -F p -f "C:\backup\sabor_paisa_backup.sql"
--
-- Para restaurar:
-- psql -U postgres -d sabor_paisa_db -f "C:\backup\sabor_paisa_backup.sql"

-- =====================================================
-- FIN DEL SCRIPT
-- =====================================================

COMMIT;

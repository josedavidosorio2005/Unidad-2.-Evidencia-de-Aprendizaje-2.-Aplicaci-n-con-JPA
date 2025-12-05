-- =====================================================
-- Script para realizar BACKUP de la Base de Datos
-- =====================================================

-- Para realizar el backup desde la línea de comandos de PostgreSQL:
-- 
-- Windows:
-- cd "C:\Program Files\PostgreSQL\15\bin"
-- pg_dump -U postgres -d productos_db -F c -b -v -f "C:\backup\productos_db_backup.backup"
--
-- O para un archivo SQL:
-- pg_dump -U postgres -d productos_db -F p -f "C:\backup\productos_db_backup.sql"
--
-- Linux/Mac:
-- pg_dump -U postgres -d productos_db -F c -b -v -f "/path/to/backup/productos_db_backup.backup"

-- =====================================================
-- Script para RESTAURAR la Base de Datos
-- =====================================================

-- Para restaurar el backup:
--
-- Windows:
-- cd "C:\Program Files\PostgreSQL\15\bin"
-- pg_restore -U postgres -d productos_db -v "C:\backup\productos_db_backup.backup"
--
-- O desde un archivo SQL:
-- psql -U postgres -d productos_db -f "C:\backup\productos_db_backup.sql"

-- =====================================================
-- Información adicional
-- =====================================================
-- Usuario: postgres
-- Contraseña: admin (cambiar según tu configuración)
-- Puerto: 5432 (por defecto)
-- Host: localhost

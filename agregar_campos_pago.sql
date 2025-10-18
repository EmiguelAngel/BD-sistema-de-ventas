-- ===============================================
-- SCRIPT PARA AGREGAR CAMPOS DE TITULAR A LA TABLA PAGO
-- ===============================================
-- Ejecuta este script en tu base de datos PostgreSQL

-- Agregar columna para el número de tarjeta (enmascarado)
ALTER TABLE PAGO 
ADD COLUMN NUMERO_TARJETA VARCHAR(20);

-- Agregar columna para el nombre del titular
ALTER TABLE PAGO 
ADD COLUMN NOMBRE_TITULAR VARCHAR(100);

-- Verificar que las columnas se agregaron correctamente
SELECT column_name, data_type, character_maximum_length 
FROM information_schema.columns 
WHERE table_name = 'pago' 
ORDER BY ordinal_position;

-- Comentarios sobre las nuevas columnas:
COMMENT ON COLUMN PAGO.NUMERO_TARJETA IS 'Número de tarjeta enmascarado (ej: ****1234) para referencia';
COMMENT ON COLUMN PAGO.NOMBRE_TITULAR IS 'Nombre del titular de la tarjeta para pagos con tarjeta de crédito/débito';

-- Mensaje de confirmación
SELECT 'Columnas agregadas exitosamente a la tabla PAGO' as resultado;
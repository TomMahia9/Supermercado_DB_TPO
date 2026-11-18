-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Sucursal.

USE Supermercado_DB_TPO;
GO

INSERT INTO Sucursal (nombre, direccion, telefono)
VALUES
    ('Sucursal Mataderos', 'Av. Directorio 5013, CABA', '011-4683-9231'),
    ('Sucursal Tapiales', 'Av. Boulogne Sur Mer 1570, GBA', '011-4688-1418'),
    ('Sucursal Nuñez', 'Av. Libertador 7112, CABA', '011-4635-3435');
GO
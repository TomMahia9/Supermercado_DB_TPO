-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Empleado.

USE Supermercado_DB_TPO;
GO

INSERT INTO Empleado (nombre, apellido, dni, fecha_ingreso, funcion, id_sucursal)
VALUES
    ('Esteban', 'Quitolbo',
     '30.414.213', '2020-01-01', 'Encargado de sucursal', 1),

    ('Susana', 'Oriani',
     '32.562.373', '2020-02-02', 'Cajera', 1),

    ('Aitor', 'Tillador',
     '34.095.048', '2021-01-01', 'Encargado de sucursal', 2),

    ('Elsa', 'Patovich',
     '36.801.688', '2021-02-02', 'Cajera', 2),

    ('Elena', 'Nito',
     '38.724.209', '2022-01-01', 'Encargada de sucursal', 3),

    ('Zoila', 'Cabra',
     '40.705.632', '2022-02-02', 'Cajera', 3);
GO
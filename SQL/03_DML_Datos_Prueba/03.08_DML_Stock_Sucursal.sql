-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Stock_Sucursal.

USE Supermercado_DB_TPO;
GO

INSERT INTO Stock_Sucursal (id_sucursal, id_producto, cantidad)
VALUES
    (1, 1, 80),
    (1, 2, 35),
    (1, 4, 120),
    (1, 5, 65),
    (1, 7, 90),
    (1, 8, 60),
    (1, 10, 30),
    (1, 13, 45),
    (1, 14, 40),
    (1, 16, 25),
    (1, 15, 25),
    (1, 18, 20),
    (1, 12, 25),
    (1, 9, 40),

    (2, 3, 75),
    (2, 1, 60),
    (2, 6, 45),
    (2, 4, 100),
    (2, 9, 70),
    (2, 7, 85),
    (2, 11, 35),
    (2, 15, 40),
    (2, 17, 30),
    (2, 18, 35),
    (2, 2, 30),

    (3, 1, 70),
    (3, 2, 40),
    (3, 5, 55),
    (3, 6, 50),
    (3, 8, 75),
    (3, 9, 65),
    (3, 12, 40),
    (3, 10, 25),
    (3, 14, 45),
    (3, 16, 35),
    (3, 11, 20);
GO
-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Compra.

USE Supermercado_DB_TPO;
GO

INSERT INTO Compra (fecha, id_proveedor, id_sucursal)
VALUES
    ('2026-10-01T09:30:00', 1, 1),
    ('2026-10-02T10:15:00', 2, 2),
    ('2026-10-03T08:45:00', 3, 3),
    ('2026-10-05T11:20:00', 4, 1),
    ('2026-10-06T14:00:00', 5, 2),
    ('2026-10-07T09:10:00', 6, 3),
    ('2026-10-08T10:40:00', 1, 3),
    ('2026-10-09T12:30:00', 3, 2);
GO
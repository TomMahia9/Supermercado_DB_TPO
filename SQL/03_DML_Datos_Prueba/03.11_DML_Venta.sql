-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Venta.

USE Supermercado_DB_TPO;
GO

INSERT INTO Venta (fecha, id_empleado, id_cliente, id_medio_pago)
VALUES
    ('2026-10-10T10:20:00', 2, 1, 1),
    ('2026-10-10T11:45:00', 4, 2, 3),
    ('2026-10-10T16:10:00', 6, NULL, 2),
    ('2026-10-11T09:35:00', 2, 3, 4),
    ('2026-10-11T12:15:00', 4, NULL, 1),
    ('2026-10-11T18:05:00', 6, 4, 3),
    ('2026-10-12T10:40:00', 2, 2, 2),
    ('2026-10-12T13:25:00', 4, 1, 4),
    ('2026-10-12T17:50:00', 6, NULL, 1),
    ('2026-10-13T09:15:00', 2, 4, 3),
    ('2026-10-13T14:30:00', 4, 3, 2),
    ('2026-10-13T19:05:00', 6, 1, 4);
GO
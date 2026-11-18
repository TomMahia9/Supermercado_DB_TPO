/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: VISTA DEL HISTORIAL DE VENTAS
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE VIEW dbo.vw_Historial_Ventas
AS
SELECT
    v.id_venta AS ID_Venta,
    v.fecha AS Fecha,
    c.nombre AS Nombre_Cliente,
    c.apellido AS Apellido_Cliente,
    e.nombre AS Nombre_Empleado,
    e.apellido AS Apellido_Empleado,
    s.nombre AS Sucursal,
    mp.nombre AS Medio_Pago
FROM dbo.Venta AS v
INNER JOIN dbo.Cliente AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN dbo.Empleado AS e
    ON v.id_empleado = e.id_empleado
INNER JOIN dbo.Sucursal AS s
    ON e.id_sucursal = s.id_sucursal
INNER JOIN dbo.Medio_Pago AS mp
    ON v.id_medio_pago = mp.id_medio_pago;
GO
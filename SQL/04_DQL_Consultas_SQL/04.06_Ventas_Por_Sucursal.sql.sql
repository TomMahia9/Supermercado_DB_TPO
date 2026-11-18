/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CANTIDAD DE VENTAS POR SUCURSAL
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    s.id_sucursal AS ID_Sucursal,
    s.nombre AS Sucursal,
    COUNT(v.id_venta) AS Cantidad_Ventas
FROM dbo.Sucursal AS s
LEFT JOIN dbo.Empleado AS e
    ON s.id_sucursal = e.id_sucursal
LEFT JOIN dbo.Venta AS v
    ON e.id_empleado = v.id_empleado
GROUP BY
    s.id_sucursal,
    s.nombre
ORDER BY
    Cantidad_Ventas DESC,
    s.nombre ASC;
GO
/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: FACTURACION TOTAL POR SUCURSAL
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    s.id_sucursal AS ID_Sucursal,
    s.nombre AS Sucursal,
    COUNT(DISTINCT v.id_venta) AS Cantidad_Ventas,
    CAST(
        COALESCE(SUM(dv.cantidad * dv.precio_unitario), 0)
        AS DECIMAL(18,2)
    ) AS Facturacion_Total
FROM dbo.Sucursal AS s
LEFT JOIN dbo.Empleado AS e
    ON s.id_sucursal = e.id_sucursal
LEFT JOIN dbo.Venta AS v
    ON e.id_empleado = v.id_empleado
LEFT JOIN dbo.Detalle_Venta AS dv
    ON v.id_venta = dv.id_venta
GROUP BY
    s.id_sucursal,
    s.nombre
ORDER BY
    Facturacion_Total DESC,
    s.nombre ASC;
GO
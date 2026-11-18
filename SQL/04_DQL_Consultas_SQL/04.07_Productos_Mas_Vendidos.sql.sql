/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRODUCTOS MAS VENDIDOS
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,
    SUM(dv.cantidad) AS Unidades_Vendidas
FROM dbo.Producto AS p
INNER JOIN dbo.Detalle_Venta AS dv
    ON p.id_producto = dv.id_producto
GROUP BY
    p.id_producto,
    p.nombre
ORDER BY
    Unidades_Vendidas DESC,
    p.nombre ASC;
GO
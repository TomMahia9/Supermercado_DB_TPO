/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRODUCTOS QUE NUNCA FUERON VENDIDOS
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,
    p.precio_venta AS Precio_Venta
FROM dbo.Producto AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Detalle_Venta AS dv
    WHERE dv.id_producto = p.id_producto
)
ORDER BY
    p.nombre ASC;
GO
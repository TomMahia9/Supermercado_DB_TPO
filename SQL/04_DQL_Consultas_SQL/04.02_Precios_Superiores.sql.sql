/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRODUCTOS CON PRECIO SUPERIOR AL PROMEDIO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,
    p.precio_venta AS Precio_Venta
FROM dbo.Producto AS p
WHERE p.precio_venta > (
    SELECT AVG(precio_venta)
    FROM dbo.Producto
)
ORDER BY
    p.precio_venta DESC;
GO
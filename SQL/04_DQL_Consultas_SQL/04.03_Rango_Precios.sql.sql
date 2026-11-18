/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CONSULTA DE PRODUCTOS POR RANGO DE PRECIOS
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,
    c.nombre AS Categoria,
    p.precio_venta AS Precio_Venta
FROM dbo.Producto AS p
INNER JOIN dbo.Categoria AS c
    ON p.id_categoria = c.id_categoria
WHERE
    p.precio_venta BETWEEN 1000 AND 5000
ORDER BY
    p.precio_venta ASC,
    p.nombre ASC;
GO
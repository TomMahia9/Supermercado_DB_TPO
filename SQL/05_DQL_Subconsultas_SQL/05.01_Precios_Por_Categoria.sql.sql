/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRODUCTOS CON PRECIO SUPERIOR AL PROMEDIO DE SU CATEGORIA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,
    c.nombre AS Categoria,
    p.precio_venta AS Precio_Venta,
    (
        SELECT CAST(AVG(p2.precio_venta) AS DECIMAL(12,2))
        FROM dbo.Producto AS p2
        WHERE p2.id_categoria = p.id_categoria
    ) AS Promedio_Categoria
FROM dbo.Producto AS p
INNER JOIN dbo.Categoria AS c
    ON p.id_categoria = c.id_categoria
WHERE
    p.precio_venta > (
        SELECT AVG(p3.precio_venta)
        FROM dbo.Producto AS p3
        WHERE p3.id_categoria = p.id_categoria
    )
ORDER BY
    c.nombre ASC,
    p.precio_venta DESC;
GO
/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CANTIDAD DE PRODUCTOS POR CATEGORIA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    c.id_categoria AS ID_Categoria,
    c.nombre AS Categoria,
    COUNT(p.id_producto) AS Cantidad_Productos
FROM dbo.Categoria AS c
INNER JOIN dbo.Producto AS p
    ON c.id_categoria = p.id_categoria
GROUP BY
    c.id_categoria,
    c.nombre
HAVING
    COUNT(p.id_producto) > 1
ORDER BY
    Cantidad_Productos DESC,
    c.nombre ASC;
GO
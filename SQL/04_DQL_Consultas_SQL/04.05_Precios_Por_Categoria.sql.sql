/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRECIO PROMEDIO, MINIMO Y MAXIMO POR CATEGORIA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    c.id_categoria AS ID_Categoria,
    c.nombre AS Categoria,
    COUNT(p.id_producto) AS Cantidad_Productos,
    CAST(AVG(p.precio_venta) AS DECIMAL(12,2)) AS Precio_Promedio,
    MIN(p.precio_venta) AS Precio_Minimo,
    MAX(p.precio_venta) AS Precio_Maximo
FROM dbo.Categoria AS c
INNER JOIN dbo.Producto AS p
    ON c.id_categoria = p.id_categoria
GROUP BY
    c.id_categoria,
    c.nombre
ORDER BY
    Precio_Promedio DESC;
GO
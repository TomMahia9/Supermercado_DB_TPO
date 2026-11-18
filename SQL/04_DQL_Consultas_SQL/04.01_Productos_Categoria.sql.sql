/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CONSULTA DE PRODUCTOS POR CATEGORIA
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
ORDER BY
    c.nombre ASC,
    p.nombre ASC;
GO
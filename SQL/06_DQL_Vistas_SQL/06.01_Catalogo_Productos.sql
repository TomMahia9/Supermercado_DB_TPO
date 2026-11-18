/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: VISTA DEL CATALOGO DE PRODUCTOS
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE VIEW dbo.vw_Catalogo_Productos
AS
SELECT
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,
    p.descripcion AS Descripcion,
    c.nombre AS Categoria,
    p.precio_venta AS Precio_Venta
FROM dbo.Producto AS p
INNER JOIN dbo.Categoria AS c
    ON p.id_categoria = c.id_categoria;
GO
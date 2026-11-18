/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DE LA FUNCION STOCK TOTAL
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,
    dbo.fn_Stock_Total(p.id_producto) AS Stock_Total
FROM dbo.Producto AS p
ORDER BY p.id_producto;
GO
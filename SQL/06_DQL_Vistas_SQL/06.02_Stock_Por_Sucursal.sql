/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: VISTA DE STOCK POR SUCURSAL
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE VIEW dbo.vw_Stock_Por_Sucursal
AS
SELECT
    s.id_sucursal AS ID_Sucursal,
    s.nombre AS Sucursal,
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,
    ss.cantidad AS Stock_Disponible
FROM dbo.Stock_Sucursal AS ss
INNER JOIN dbo.Sucursal AS s
    ON ss.id_sucursal = s.id_sucursal
INNER JOIN dbo.Producto AS p
    ON ss.id_producto = p.id_producto;
GO
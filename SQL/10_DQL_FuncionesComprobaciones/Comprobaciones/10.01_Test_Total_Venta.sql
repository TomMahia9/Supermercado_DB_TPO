/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DE LA FUNCION TOTAL DE VENTA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    v.id_venta AS ID_Venta,
    dbo.fn_Total_Venta(v.id_venta) AS Total_Venta
FROM dbo.Venta AS v
ORDER BY v.id_venta;
GO
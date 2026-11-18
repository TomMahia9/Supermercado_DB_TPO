/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DE VENTAS POR CLIENTE
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT *
FROM dbo.fn_Ventas_Cliente(1)
ORDER BY Fecha, ID_Venta;
GO
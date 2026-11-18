USE Supermercado_DB_TPO;
GO

SELECT *
FROM dbo.vw_Facturacion_Por_Sucursal
ORDER BY Facturacion_Total DESC;
GO
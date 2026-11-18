USE Supermercado_DB_TPO;
GO

SELECT *
FROM dbo.vw_Stock_Por_Sucursal
ORDER BY Sucursal, Producto;
GO
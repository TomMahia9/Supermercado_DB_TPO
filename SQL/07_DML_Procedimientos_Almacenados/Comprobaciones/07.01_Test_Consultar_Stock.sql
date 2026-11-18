USE Supermercado_DB_TPO;
GO

EXEC dbo.sp_Consultar_Stock_Producto
    @id_producto = 1;
GO
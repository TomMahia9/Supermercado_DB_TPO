/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: FUNCION PARA CALCULAR EL STOCK DE UN PRODUCTO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE OR ALTER FUNCTION dbo.fn_Stock_Total
(
    @id_producto INT
)
RETURNS INT
AS
BEGIN
    DECLARE @stock_total INT;

    SELECT
        @stock_total = COALESCE(SUM(cantidad), 0)
    FROM dbo.Stock_Sucursal
    WHERE id_producto = @id_producto;

    RETURN @stock_total;
END;
GO
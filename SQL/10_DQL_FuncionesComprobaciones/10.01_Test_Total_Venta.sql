/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: FUNCION PARA CALCULAR EL TOTAL DE UNA VENTA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE OR ALTER FUNCTION dbo.fn_Total_Venta
(
    @id_venta INT
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @total DECIMAL(18,2);

    SELECT
        @total = COALESCE(
            SUM(cantidad * precio_unitario),
            0
        )
    FROM dbo.Detalle_Venta
    WHERE id_venta = @id_venta;

    RETURN @total;
END;
GO
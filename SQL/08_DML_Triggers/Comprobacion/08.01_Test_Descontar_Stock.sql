/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DEL DESCUENTO DE STOCK POR VENTA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

DECLARE @stock_antes INT;
DECLARE @stock_despues INT;

BEGIN TRY
    BEGIN TRANSACTION;

    -- 1. Consultar el stock inicial
    SELECT
        @stock_antes = cantidad
    FROM dbo.Stock_Sucursal
    WHERE id_producto = 2
      AND id_sucursal = 1;

    SELECT
        1 AS ID_Venta,
        2 AS ID_Producto,
        1 AS ID_Sucursal,
        @stock_antes AS Stock_Antes;

    -- 2. Registrar una unidad vendida
    INSERT INTO dbo.Detalle_Venta (
        id_venta,
        id_producto,
        cantidad,
        precio_unitario
    )
    VALUES (
        1,
        2,
        1,
        3900.00
    );

    -- 3. Consultar el stock actualizado
    SELECT
        @stock_despues = cantidad
    FROM dbo.Stock_Sucursal
    WHERE id_producto = 2
      AND id_sucursal = 1;

    SELECT
        1 AS ID_Venta,
        2 AS ID_Producto,
        1 AS ID_Sucursal,
        @stock_despues AS Stock_Despues;

    -- 4. Verificar el descuento
    IF @stock_despues IS NULL
       OR @stock_antes IS NULL
       OR @stock_despues <> @stock_antes - 1
    BEGIN
        THROW 50016, 'El stock no se desconto correctamente.', 1;
    END;

    -- 5. Revertir los cambios
    ROLLBACK TRANSACTION;

    PRINT 'Prueba correcta. Cambios revertidos.';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
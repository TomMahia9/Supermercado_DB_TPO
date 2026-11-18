/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DEL AJUSTE DE STOCK
   ============================================================ */

USE Supermercado_DB_TPO;
GO

DECLARE @id_venta INT;
DECLARE @id_producto INT;
DECLARE @id_sucursal INT;
DECLARE @cantidad_original INT;
DECLARE @stock_original INT;
DECLARE @stock_actualizado INT;

BEGIN TRY

    -- Buscar un detalle de venta con stock disponible
    SELECT TOP 1
        @id_venta = dv.id_venta,
        @id_producto = dv.id_producto,
        @id_sucursal = e.id_sucursal,
        @cantidad_original = dv.cantidad,
        @stock_original = ss.cantidad
    FROM dbo.Detalle_Venta AS dv
    INNER JOIN dbo.Venta AS v
        ON dv.id_venta = v.id_venta
    INNER JOIN dbo.Empleado AS e
        ON v.id_empleado = e.id_empleado
    INNER JOIN dbo.Stock_Sucursal AS ss
        ON e.id_sucursal = ss.id_sucursal
       AND dv.id_producto = ss.id_producto
    WHERE ss.cantidad >= 2
    ORDER BY dv.id_venta, dv.id_producto;

    IF @id_venta IS NULL
    BEGIN
        THROW 50014, 'No se encontro una venta valida para la prueba.', 1;
    END;

    BEGIN TRANSACTION;

    -- Mostrar valores originales
    SELECT
        @id_venta AS ID_Venta,
        @id_producto AS ID_Producto,
        @cantidad_original AS Cantidad_Vendida_Antes,
        @stock_original AS Stock_Antes;

    -- Aumentar la cantidad vendida en 2 unidades
    UPDATE dbo.Detalle_Venta
    SET cantidad = @cantidad_original + 2
    WHERE id_venta = @id_venta
      AND id_producto = @id_producto;

    -- Consultar stock actualizado
    SELECT
        @stock_actualizado = cantidad
    FROM dbo.Stock_Sucursal
    WHERE id_sucursal = @id_sucursal
      AND id_producto = @id_producto;

    SELECT
        @id_venta AS ID_Venta,
        @id_producto AS ID_Producto,
        @cantidad_original + 2 AS Cantidad_Vendida_Despues,
        @stock_actualizado AS Stock_Despues;

    -- Verificar el descuento
    IF @stock_actualizado <> @stock_original - 2
    BEGIN
        THROW 50015, 'El stock no se ajusto correctamente.', 1;
    END;

    -- Revertir todos los cambios
    ROLLBACK TRANSACTION;

    PRINT 'Prueba correcta. Cambios revertidos.';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
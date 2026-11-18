/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRUEBA INTEGRAL DE VENTA Y STOCK
   ============================================================ */

USE Supermercado_DB_TPO;
GO

DECLARE @id_venta INT = 1;
DECLARE @id_producto INT = 2;
DECLARE @id_sucursal INT = 1;
DECLARE @cantidad_vendida INT = 5;

DECLARE @stock_antes INT;
DECLARE @stock_despues INT;
DECLARE @detalle_registrado INT;

BEGIN TRY

    -- 1. Verificar que la venta corresponda a la sucursal
    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Venta AS v
        INNER JOIN dbo.Empleado AS e
            ON v.id_empleado = e.id_empleado
        WHERE v.id_venta = @id_venta
          AND e.id_sucursal = @id_sucursal
    )
        THROW 50050, 'La venta no pertenece a la sucursal indicada.', 1;

    -- 2. Evitar claves primarias duplicadas
    IF EXISTS (
        SELECT 1
        FROM dbo.Detalle_Venta
        WHERE id_venta = @id_venta
          AND id_producto = @id_producto
    )
        THROW 50051, 'El producto ya existe en esta venta.', 1;

    BEGIN TRANSACTION;

    -- 3. Consultar stock inicial
    SELECT @stock_antes = cantidad
    FROM dbo.Stock_Sucursal
    WHERE id_sucursal = @id_sucursal
      AND id_producto = @id_producto;

    IF @stock_antes IS NULL
        THROW 50052, 'No existe registro de stock.', 1;

    SELECT
        @id_venta AS ID_Venta,
        @id_producto AS ID_Producto,
        @id_sucursal AS ID_Sucursal,
        @stock_antes AS Stock_Antes;

    -- 4. Registrar venta de 5 unidades
    INSERT INTO dbo.Detalle_Venta (
        id_venta,
        id_producto,
        cantidad,
        precio_unitario
    )
    VALUES (
        @id_venta,
        @id_producto,
        @cantidad_vendida,
        3900.00
    );

    -- 5. Consultar stock actualizado
    SELECT @stock_despues = cantidad
    FROM dbo.Stock_Sucursal
    WHERE id_sucursal = @id_sucursal
      AND id_producto = @id_producto;

    SELECT
        @id_venta AS ID_Venta,
        @id_producto AS ID_Producto,
        @id_sucursal AS ID_Sucursal,
        @stock_despues AS Stock_Despues;

    -- 6. Verificar que el detalle fue registrado
    SELECT @detalle_registrado = COUNT(*)
    FROM dbo.Detalle_Venta
    WHERE id_venta = @id_venta
      AND id_producto = @id_producto
      AND cantidad = @cantidad_vendida;

    -- 7. Validar la operacion
    IF @stock_despues IS NULL
       OR @stock_despues <> @stock_antes - @cantidad_vendida
       OR @detalle_registrado <> 1
    BEGIN
        THROW 50053, 'La venta no actualizo correctamente el stock.', 1;
    END;

    SELECT
        'CORRECTO: Venta registrada y stock descontado'
            AS Resultado;

    -- 8. Revertir los cambios
    ROLLBACK TRANSACTION;

    -- 9. Verificar restauracion del stock
    SELECT
        cantidad AS Stock_Final
    FROM dbo.Stock_Sucursal
    WHERE id_sucursal = @id_sucursal
      AND id_producto = @id_producto;

    -- 10. Verificar que el detalle no permanezca registrado
    SELECT
        COUNT(*) AS Detalles_Finales
    FROM dbo.Detalle_Venta
    WHERE id_venta = @id_venta
      AND id_producto = @id_producto;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error;

END CATCH;
GO
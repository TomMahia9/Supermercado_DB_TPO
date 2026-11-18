/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRUEBA INTEGRAL DE COMPRA Y STOCK
   ============================================================ */

USE Supermercado_DB_TPO;
GO

DECLARE @id_compra INT = 1;
DECLARE @id_producto INT = 4;
DECLARE @id_sucursal INT = 1;
DECLARE @cantidad_comprada INT = 10;

DECLARE @stock_antes INT;
DECLARE @stock_despues INT;
DECLARE @detalle_registrado INT;

BEGIN TRY

    -- Verificar que la compra pertenezca a la sucursal
    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Compra
        WHERE id_compra = @id_compra
          AND id_sucursal = @id_sucursal
    )
        THROW 50040, 'La compra no pertenece a la sucursal indicada.', 1;

    -- Evitar duplicar una clave primaria
    IF EXISTS (
        SELECT 1
        FROM dbo.Detalle_Compra
        WHERE id_compra = @id_compra
          AND id_producto = @id_producto
    )
        THROW 50041, 'El producto ya existe en esta compra.', 1;

    BEGIN TRANSACTION;

    -- 1. Consultar stock inicial
    SELECT @stock_antes = cantidad
    FROM dbo.Stock_Sucursal
    WHERE id_sucursal = @id_sucursal
      AND id_producto = @id_producto;

    IF @stock_antes IS NULL
        THROW 50042, 'No existe registro de stock para la prueba.', 1;

    SELECT
        @id_compra AS ID_Compra,
        @id_producto AS ID_Producto,
        @id_sucursal AS ID_Sucursal,
        @stock_antes AS Stock_Antes;

    -- 2. Registrar compra de 10 unidades
    INSERT INTO dbo.Detalle_Compra (
        id_compra,
        id_producto,
        cantidad,
        precio_unitario
    )
    VALUES (
        @id_compra,
        @id_producto,
        @cantidad_comprada,
        2000.00
    );

    -- 3. Consultar stock posterior
    SELECT @stock_despues = cantidad
    FROM dbo.Stock_Sucursal
    WHERE id_sucursal = @id_sucursal
      AND id_producto = @id_producto;

    SELECT
        @id_compra AS ID_Compra,
        @id_producto AS ID_Producto,
        @id_sucursal AS ID_Sucursal,
        @stock_despues AS Stock_Despues;

    -- 4. Verificar detalle registrado
    SELECT @detalle_registrado = COUNT(*)
    FROM dbo.Detalle_Compra
    WHERE id_compra = @id_compra
      AND id_producto = @id_producto
      AND cantidad = @cantidad_comprada;

    -- 5. Validar la operación completa
    IF @stock_despues IS NULL
       OR @stock_despues <> @stock_antes + @cantidad_comprada
       OR @detalle_registrado <> 1
    BEGIN
        THROW 50043, 'La compra no actualizo correctamente el stock.', 1;
    END;

    SELECT
        'CORRECTO: Compra registrada y stock actualizado'
            AS Resultado;

    -- 6. Revertir la prueba
    ROLLBACK TRANSACTION;

    SELECT
        cantidad AS Stock_Final
    FROM dbo.Stock_Sucursal
    WHERE id_sucursal = @id_sucursal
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
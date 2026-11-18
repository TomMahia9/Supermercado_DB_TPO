/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DEL AUMENTO DE STOCK POR COMPRA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

DECLARE @id_compra INT;
DECLARE @id_producto INT;
DECLARE @id_sucursal INT;
DECLARE @precio_unitario DECIMAL(12,2);
DECLARE @stock_antes INT;
DECLARE @stock_despues INT;

BEGIN TRY

    -- Buscar una compra y un producto que no esten
    -- relacionados previamente en Detalle_Compra
    SELECT TOP 1
        @id_compra = c.id_compra,
        @id_producto = ss.id_producto,
        @id_sucursal = c.id_sucursal,
        @precio_unitario = p.precio_venta
    FROM dbo.Compra AS c
    INNER JOIN dbo.Stock_Sucursal AS ss
        ON c.id_sucursal = ss.id_sucursal
    INNER JOIN dbo.Producto AS p
        ON ss.id_producto = p.id_producto
    WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.Detalle_Compra AS dc
        WHERE dc.id_compra = c.id_compra
          AND dc.id_producto = ss.id_producto
    )
    ORDER BY
        c.id_compra,
        ss.id_producto;

    IF @id_compra IS NULL
    BEGIN
        THROW 50020, 'No se encontro una combinacion valida.', 1;
    END;

    BEGIN TRANSACTION;

    -- Consultar stock inicial
    SELECT
        @stock_antes = cantidad
    FROM dbo.Stock_Sucursal
    WHERE id_sucursal = @id_sucursal
      AND id_producto = @id_producto;

    SELECT
        @id_compra AS ID_Compra,
        @id_producto AS ID_Producto,
        @id_sucursal AS ID_Sucursal,
        @stock_antes AS Stock_Antes;

    -- Registrar una compra de 5 unidades
    INSERT INTO dbo.Detalle_Compra (
        id_compra,
        id_producto,
        cantidad,
        precio_unitario
    )
    VALUES (
        @id_compra,
        @id_producto,
        5,
        @precio_unitario
    );

    -- Consultar stock despues de la compra
    SELECT
        @stock_despues = cantidad
    FROM dbo.Stock_Sucursal
    WHERE id_sucursal = @id_sucursal
      AND id_producto = @id_producto;

    SELECT
        @id_compra AS ID_Compra,
        @id_producto AS ID_Producto,
        @id_sucursal AS ID_Sucursal,
        @stock_despues AS Stock_Despues;

    -- Verificar que el stock haya aumentado en 5
    IF @stock_despues <> @stock_antes + 5
    BEGIN
        THROW 50021, 'El stock no aumento correctamente.', 1;
    END;

    -- Revertir la compra de prueba
    ROLLBACK TRANSACTION;

    PRINT 'Prueba correcta. Cambios revertidos.';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: MANEJO DE ERROR POR STOCK INSUFICIENTE
   ============================================================ */

USE Supermercado_DB_TPO;
GO

-- Consultar el stock original
SELECT
    id_producto AS ID_Producto,
    id_sucursal AS ID_Sucursal,
    cantidad AS Stock_Original
FROM dbo.Stock_Sucursal
WHERE id_producto = 2
  AND id_sucursal = 1;
GO

BEGIN TRY
    BEGIN TRANSACTION;

    -- Intentar vender 100 unidades cuando solo hay 35
    INSERT INTO dbo.Detalle_Venta (
        id_venta,
        id_producto,
        cantidad,
        precio_unitario
    )
    VALUES (
        1,
        2,
        100,
        3900.00
    );

    -- Si no se produce un error, revertir la prueba
    ROLLBACK TRANSACTION;

    SELECT
        'ERROR: La venta fue aceptada incorrectamente.' AS Resultado;

END TRY
BEGIN CATCH

    -- Revertir la transaccion si sigue activa
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error,
        ERROR_PROCEDURE() AS Procedimiento,
        ERROR_LINE() AS Linea_Error;

END CATCH;
GO

-- Verificar que el stock no haya cambiado
SELECT
    id_producto AS ID_Producto,
    id_sucursal AS ID_Sucursal,
    cantidad AS Stock_Final
FROM dbo.Stock_Sucursal
WHERE id_producto = 2
  AND id_sucursal = 1;
GO

-- Verificar que el detalle rechazado no exista
SELECT
    COUNT(*) AS Detalles_Registrados
FROM dbo.Detalle_Venta
WHERE id_venta = 1
  AND id_producto = 2;
GO
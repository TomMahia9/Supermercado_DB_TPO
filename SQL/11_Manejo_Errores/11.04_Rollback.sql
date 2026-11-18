/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DE TRANSACCIONES Y ROLLBACK
   ============================================================ */

USE Supermercado_DB_TPO;
GO

DECLARE @precio_original DECIMAL(12,2);
DECLARE @precio_modificado DECIMAL(12,2);

-- Consultar el precio original
SELECT
    @precio_original = precio_venta
FROM dbo.Producto
WHERE id_producto = 1;

SELECT
    id_producto AS ID_Producto,
    nombre AS Producto,
    precio_venta AS Precio_Original
FROM dbo.Producto
WHERE id_producto = 1;

BEGIN TRY

    BEGIN TRANSACTION;

    -- Primera operacion: modificar el precio
    UPDATE dbo.Producto
    SET precio_venta = 5000.00
    WHERE id_producto = 1;

    -- Comprobar que el cambio se realizo
    SELECT
        @precio_modificado = precio_venta
    FROM dbo.Producto
    WHERE id_producto = 1;

    SELECT
        id_producto AS ID_Producto,
        nombre AS Producto,
        precio_venta AS Precio_Temporal
    FROM dbo.Producto
    WHERE id_producto = 1;

    -- Segunda operacion: simular un error
    THROW 50030, 'Error simulado. Se debe revertir la transaccion.', 1;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    -- Revertir la transaccion completa
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error;

END CATCH;

-- Comprobar que se recupero el precio original
SELECT
    id_producto AS ID_Producto,
    nombre AS Producto,
    precio_venta AS Precio_Final
FROM dbo.Producto
WHERE id_producto = 1;

-- Verificar que la restauracion fue correcta
SELECT
    CASE
        WHEN precio_venta = @precio_original
            THEN 'CORRECTO: Precio restaurado'
        ELSE 'ERROR: Precio no restaurado'
    END AS Resultado
FROM dbo.Producto
WHERE id_producto = 1;
GO
/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRUEBA INTEGRAL DE INTEGRIDAD REFERENCIAL
   ============================================================ */

USE Supermercado_DB_TPO;
GO

DECLARE @cantidad_antes INT;
DECLARE @cantidad_despues INT;

-- Contar productos antes de la prueba
SELECT @cantidad_antes = COUNT(*)
FROM dbo.Producto;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Intentar registrar un producto con categoria inexistente
    INSERT INTO dbo.Producto (
        nombre,
        descripcion,
        precio_venta,
        id_categoria
    )
    VALUES (
        'Producto de prueba',
        'Prueba de integridad referencial',
        1000.00,
        9999
    );

    -- Revertir incluso si la insercion fuera aceptada
    ROLLBACK TRANSACTION;

    SELECT
        'ERROR: Se acepto una categoria inexistente.' AS Resultado;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error;

END CATCH;

-- Contar productos despues de la prueba
SELECT @cantidad_despues = COUNT(*)
FROM dbo.Producto;

SELECT
    @cantidad_antes AS Productos_Antes,
    @cantidad_despues AS Productos_Despues,
    CASE
        WHEN @cantidad_antes = @cantidad_despues
            THEN 'CORRECTO: Cantidad sin cambios'
        ELSE 'ERROR: Se modifico la cantidad'
    END AS Resultado;
GO
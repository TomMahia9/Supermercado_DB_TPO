/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRUEBA INTEGRAL DE SEGURIDAD Y TRANSACCIONES
   ============================================================ */

USE Supermercado_DB_TPO;
GO

-- ============================================================
-- 1. CONSULTAR PRECIO ORIGINAL
-- ============================================================

SELECT
    id_producto AS ID_Producto,
    nombre AS Producto,
    precio_venta AS Precio_Original
FROM dbo.Producto
WHERE id_producto = 1;
GO


-- ============================================================
-- 2. ADMINISTRADOR: ACTUALIZACION AUTORIZADA
-- ============================================================

BEGIN TRY

    BEGIN TRANSACTION;

    EXECUTE AS USER = 'usuario_administrador';

    UPDATE dbo.Producto
    SET precio_venta = 5000.00
    WHERE id_producto = 1;

    SELECT
        USER_NAME() AS Usuario,
        precio_venta AS Precio_Temporal,
        'CORRECTO: Actualizacion autorizada' AS Resultado
    FROM dbo.Producto
    WHERE id_producto = 1;

    REVERT;

    ROLLBACK TRANSACTION;

END TRY
BEGIN CATCH

    IF USER_NAME() = 'usuario_administrador'
        REVERT;

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error;

END CATCH;
GO


-- ============================================================
-- 3. AUDITOR: ACTUALIZACION NO AUTORIZADA
-- ============================================================

BEGIN TRY

    BEGIN TRANSACTION;

    EXECUTE AS USER = 'usuario_auditor';

    UPDATE dbo.Producto
    SET precio_venta = 6000.00
    WHERE id_producto = 1;

    REVERT;

    ROLLBACK TRANSACTION;

    SELECT
        'ERROR: El auditor pudo modificar el producto'
            AS Resultado;

END TRY
BEGIN CATCH

    DECLARE @numero_error INT = ERROR_NUMBER();
    DECLARE @mensaje_error NVARCHAR(4000) = ERROR_MESSAGE();

    IF USER_NAME() = 'usuario_auditor'
        REVERT;

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        @numero_error AS Numero_Error,
        @mensaje_error AS Mensaje_Error,
        CASE
            WHEN @numero_error = 229
                THEN 'CORRECTO: Acceso denegado'
            ELSE 'ERROR: Revisar el error recibido'
        END AS Resultado;

END CATCH;
GO


-- ============================================================
-- 4. COMPROBAR PRECIO FINAL
-- ============================================================

SELECT
    id_producto AS ID_Producto,
    nombre AS Producto,
    precio_venta AS Precio_Final,
    CASE
        WHEN precio_venta = 2400.00
            THEN 'CORRECTO: Precio conservado'
        ELSE 'REVISAR: Precio diferente al esperado'
    END AS Resultado
FROM dbo.Producto
WHERE id_producto = 1;
GO
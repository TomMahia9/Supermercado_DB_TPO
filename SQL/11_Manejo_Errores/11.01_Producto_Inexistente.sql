/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: MANEJO DE ERROR POR PRODUCTO INEXISTENTE
   ============================================================ */

USE Supermercado_DB_TPO;
GO

BEGIN TRY

    -- Intentar consultar un producto inexistente
    EXEC dbo.sp_Consultar_Stock_Producto
        @id_producto = 9999;

END TRY
BEGIN CATCH

    -- Capturar el error generado por el procedimiento
    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error,
        ERROR_PROCEDURE() AS Procedimiento,
        ERROR_LINE() AS Linea_Error;

END CATCH;
GO
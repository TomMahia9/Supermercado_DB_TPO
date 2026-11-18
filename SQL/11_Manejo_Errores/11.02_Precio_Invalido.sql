/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: MANEJO DE ERROR POR PRECIO INVALIDO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

-- Consultar el precio original
SELECT
    id_producto AS ID_Producto,
    nombre AS Producto,
    precio_venta AS Precio_Original
FROM dbo.Producto
WHERE id_producto = 1;
GO

-- Intentar actualizar con un precio invalido
BEGIN TRY

    EXEC dbo.sp_Actualizar_Precio_Producto
        @id_producto = 1,
        @nuevo_precio = -500.00;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error,
        ERROR_PROCEDURE() AS Procedimiento,
        ERROR_LINE() AS Linea_Error;

END CATCH;
GO

-- Verificar que el precio no haya cambiado
SELECT
    id_producto AS ID_Producto,
    nombre AS Producto,
    precio_venta AS Precio_Final
FROM dbo.Producto
WHERE id_producto = 1;
GO
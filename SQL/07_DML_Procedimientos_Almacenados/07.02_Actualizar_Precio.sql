/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PROCEDIMIENTO PARA ACTUALIZAR
                EL PRECIO DE VENTA DE UN PRODUCTO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE PROCEDURE dbo.sp_Actualizar_Precio_Producto
    @id_producto INT,
    @nuevo_precio DECIMAL(12,2)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Producto
        WHERE id_producto = @id_producto
    )
    BEGIN
        THROW 50002, 'El producto indicado no existe.', 1;
    END;

    IF @nuevo_precio IS NULL OR @nuevo_precio <= 0
    BEGIN
        THROW 50003, 'El nuevo precio debe ser mayor a cero.', 1;
    END;

    UPDATE dbo.Producto
    SET precio_venta = @nuevo_precio
    WHERE id_producto = @id_producto;

    SELECT
        id_producto AS ID_Producto,
        nombre AS Producto,
        precio_venta AS Precio_Actualizado
    FROM dbo.Producto
    WHERE id_producto = @id_producto;
END;
GO
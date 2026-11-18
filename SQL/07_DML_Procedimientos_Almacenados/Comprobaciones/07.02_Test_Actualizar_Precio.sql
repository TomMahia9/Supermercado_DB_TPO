/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DE ACTUALIZACION DE PRECIO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

BEGIN TRANSACTION;

EXEC dbo.sp_Actualizar_Precio_Producto
    @id_producto = 1,
    @nuevo_precio = 3500.00;

SELECT
    id_producto,
    nombre,
    precio_venta
FROM dbo.Producto
WHERE id_producto = 1;

ROLLBACK TRANSACTION;
GO
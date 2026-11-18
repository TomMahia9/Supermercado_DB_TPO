/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DEL REGISTRO DE COMPRA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

BEGIN TRY
    BEGIN TRANSACTION;

    -- Registrar compra de prueba
    EXEC dbo.sp_Registrar_Compra
        @id_proveedor = 1,
        @id_sucursal = 1,
        @fecha = '2026-11-18';

    -- Verificar la compra registrada
    SELECT TOP 1
        id_compra,
        fecha,
        id_proveedor,
        id_sucursal
    FROM dbo.Compra
    WHERE id_proveedor = 1
      AND id_sucursal = 1
      AND fecha = '2026-11-18'
    ORDER BY id_compra DESC;

    -- Revertir los cambios
    ROLLBACK TRANSACTION;

    PRINT 'Prueba finalizada. Los cambios fueron revertidos.';

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;
END CATCH;
GO
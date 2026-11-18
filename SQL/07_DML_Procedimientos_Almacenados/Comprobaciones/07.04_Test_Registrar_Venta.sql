/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DEL REGISTRO DE VENTA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

BEGIN TRY

    BEGIN TRANSACTION;

    -- Registrar venta de prueba
    EXEC dbo.sp_Registrar_Venta
        @id_cliente = 1,
        @id_empleado = 1,
        @id_medio_pago = 1,
        @fecha = '2026-11-18';

    -- Verificar la venta registrada
    SELECT TOP 1
        id_venta,
        fecha,
        id_cliente,
        id_empleado,
        id_medio_pago
    FROM dbo.Venta
    WHERE id_cliente = 1
      AND id_empleado = 1
      AND id_medio_pago = 1
      AND fecha = '2026-11-18'
    ORDER BY id_venta DESC;

    -- Revertir la venta de prueba
    ROLLBACK TRANSACTION;

    PRINT 'Prueba finalizada. Los cambios fueron revertidos.';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
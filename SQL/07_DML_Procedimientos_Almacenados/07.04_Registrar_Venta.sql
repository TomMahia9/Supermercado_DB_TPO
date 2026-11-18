/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PROCEDIMIENTO PARA REGISTRAR UNA VENTA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE OR ALTER PROCEDURE dbo.sp_Registrar_Venta
    @id_cliente INT,
    @id_empleado INT,
    @id_medio_pago INT,
    @fecha DATETIME2
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY

        -- Validar cliente
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.Cliente
            WHERE id_cliente = @id_cliente
        )
        BEGIN
            THROW 50007, 'El cliente indicado no existe.', 1;
        END;

        -- Validar empleado
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.Empleado
            WHERE id_empleado = @id_empleado
        )
        BEGIN
            THROW 50008, 'El empleado indicado no existe.', 1;
        END;

        -- Validar medio de pago
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.Medio_Pago
            WHERE id_medio_pago = @id_medio_pago
        )
        BEGIN
            THROW 50009, 'El medio de pago indicado no existe.', 1;
        END;

        -- Validar fecha
        IF @fecha IS NULL
        BEGIN
            THROW 50010, 'La fecha de venta es obligatoria.', 1;
        END;

        BEGIN TRANSACTION;

        -- Registrar venta
        INSERT INTO dbo.Venta (
            fecha,
            id_empleado,
            id_cliente,
            id_medio_pago
        )
        VALUES (
            @fecha,
            @id_empleado,
            @id_cliente,
            @id_medio_pago
        );

        -- Obtener identificador generado
        DECLARE @id_venta_generada INT;

        SET @id_venta_generada = SCOPE_IDENTITY();

        COMMIT TRANSACTION;

        SELECT
            @id_venta_generada AS ID_Venta_Registrada;

    END TRY
    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH;
END;
GO
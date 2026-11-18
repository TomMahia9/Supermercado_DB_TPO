/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PROCEDIMIENTO PARA REGISTRAR UNA COMPRA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE OR ALTER PROCEDURE dbo.sp_Registrar_Compra
    @id_proveedor INT,
    @id_sucursal INT,
    @fecha DATETIME2
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Proveedor
        WHERE id_proveedor = @id_proveedor
    )
    BEGIN
        THROW 50004, 'El proveedor indicado no existe.', 1;
    END;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Sucursal
        WHERE id_sucursal = @id_sucursal
    )
    BEGIN
        THROW 50005, 'La sucursal indicada no existe.', 1;
    END;

    IF @fecha IS NULL
    BEGIN
        THROW 50006, 'La fecha de compra es obligatoria.', 1;
    END;

    INSERT INTO dbo.Compra (
        fecha,
        id_proveedor,
        id_sucursal
    )
    VALUES (
        @fecha,
        @id_proveedor,
        @id_sucursal
    );

    SELECT
        CAST(SCOPE_IDENTITY() AS INT) AS ID_Compra_Registrada;
END;
GO
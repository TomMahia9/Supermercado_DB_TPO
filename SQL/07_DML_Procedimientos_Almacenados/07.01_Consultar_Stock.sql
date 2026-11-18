/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PROCEDIMIENTO PARA CONSULTAR STOCK
                DE UN PRODUCTO POR SU ID
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE PROCEDURE dbo.sp_Consultar_Stock_Producto
    @id_producto INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Producto
        WHERE id_producto = @id_producto
    )
    BEGIN
        THROW 50001, 'El producto indicado no existe.', 1;
    END;

    SELECT
        p.id_producto AS ID_Producto,
        p.nombre AS Producto,
        s.nombre AS Sucursal,
        COALESCE(ss.cantidad, 0) AS Stock_Disponible
    FROM dbo.Producto AS p
    CROSS JOIN dbo.Sucursal AS s
    LEFT JOIN dbo.Stock_Sucursal AS ss
        ON p.id_producto = ss.id_producto
        AND s.id_sucursal = ss.id_sucursal
    WHERE p.id_producto = @id_producto
    ORDER BY s.nombre;
END;
GO
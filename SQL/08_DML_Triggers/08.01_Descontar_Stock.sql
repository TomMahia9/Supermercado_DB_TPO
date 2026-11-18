/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: TRIGGER PARA DESCONTAR STOCK POR VENTA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE OR ALTER TRIGGER dbo.trg_Descontar_Stock_Venta
ON dbo.Detalle_Venta
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Verificar que exista stock suficiente
    IF EXISTS (
        SELECT 1
        FROM (
            SELECT
                e.id_sucursal,
                i.id_producto,
                SUM(i.cantidad) AS Cantidad_Vendida
            FROM inserted AS i
            INNER JOIN dbo.Venta AS v
                ON i.id_venta = v.id_venta
            INNER JOIN dbo.Empleado AS e
                ON v.id_empleado = e.id_empleado
            GROUP BY
                e.id_sucursal,
                i.id_producto
        ) AS ventas
        LEFT JOIN dbo.Stock_Sucursal AS ss
            ON ventas.id_sucursal = ss.id_sucursal
            AND ventas.id_producto = ss.id_producto
        WHERE ss.id_producto IS NULL
           OR ss.cantidad < ventas.Cantidad_Vendida
    )
    BEGIN
        THROW 50011, 'Stock insuficiente para realizar la venta.', 1;
    END;

    -- Descontar las unidades vendidas
    UPDATE ss
    SET ss.cantidad = ss.cantidad - ventas.Cantidad_Vendida
    FROM dbo.Stock_Sucursal AS ss
    INNER JOIN (
        SELECT
            e.id_sucursal,
            i.id_producto,
            SUM(i.cantidad) AS Cantidad_Vendida
        FROM inserted AS i
        INNER JOIN dbo.Venta AS v
            ON i.id_venta = v.id_venta
        INNER JOIN dbo.Empleado AS e
            ON v.id_empleado = e.id_empleado
        GROUP BY
            e.id_sucursal,
            i.id_producto
    ) AS ventas
        ON ss.id_sucursal = ventas.id_sucursal
        AND ss.id_producto = ventas.id_producto;
END;
GO
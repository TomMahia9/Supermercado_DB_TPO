/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: AJUSTAR STOCK AL MODIFICAR UNA VENTA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

-- Eliminar el trigger anterior, que validaba stock negativo
DROP TRIGGER IF EXISTS dbo.trg_Validar_Stock;
GO

CREATE OR ALTER TRIGGER dbo.trg_Ajustar_Stock_Venta
ON dbo.Detalle_Venta
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Calcular la diferencia entre cantidades nuevas y anteriores
    SELECT
        e.id_sucursal,
        i.id_producto,
        SUM(i.cantidad - d.cantidad) AS Diferencia
    INTO #Cambios
    FROM inserted AS i
    INNER JOIN deleted AS d
        ON i.id_venta = d.id_venta
       AND i.id_producto = d.id_producto
    INNER JOIN dbo.Venta AS v
        ON i.id_venta = v.id_venta
    INNER JOIN dbo.Empleado AS e
        ON v.id_empleado = e.id_empleado
    GROUP BY
        e.id_sucursal,
        i.id_producto;

    -- Comprobar que exista stock suficiente
    IF EXISTS (
        SELECT 1
        FROM #Cambios AS c
        LEFT JOIN dbo.Stock_Sucursal AS ss
            ON c.id_sucursal = ss.id_sucursal
           AND c.id_producto = ss.id_producto
        WHERE c.Diferencia > 0
          AND (
              ss.id_producto IS NULL
              OR ss.cantidad < c.Diferencia
          )
    )
    BEGIN
        THROW 50013, 'Stock insuficiente para modificar la venta.', 1;
    END;

    -- Ajustar el stock
    UPDATE ss
    SET ss.cantidad = ss.cantidad - c.Diferencia
    FROM dbo.Stock_Sucursal AS ss
    INNER JOIN #Cambios AS c
        ON ss.id_sucursal = c.id_sucursal
       AND ss.id_producto = c.id_producto
    WHERE c.Diferencia <> 0;
END;
GO
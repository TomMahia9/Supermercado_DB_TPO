/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CURSOR DE VENTAS POR SUCURSAL
   ============================================================ */

USE Supermercado_DB_TPO;
GO

DECLARE @id_sucursal INT;
DECLARE @sucursal VARCHAR(150);
DECLARE @cantidad_ventas INT;
DECLARE @facturacion_total DECIMAL(18,2);

DECLARE @Resultados TABLE (
    ID_Sucursal INT,
    Sucursal VARCHAR(150),
    Cantidad_Ventas INT,
    Facturacion_Total DECIMAL(18,2)
);

-- Declarar cursor para recorrer las sucursales
DECLARE cursor_ventas_sucursal CURSOR LOCAL FAST_FORWARD
FOR
    SELECT
        id_sucursal,
        nombre
    FROM dbo.Sucursal
    ORDER BY id_sucursal;

OPEN cursor_ventas_sucursal;

FETCH NEXT FROM cursor_ventas_sucursal
INTO @id_sucursal, @sucursal;

WHILE @@FETCH_STATUS = 0
BEGIN

    -- Calcular ventas y facturacion de la sucursal
    SELECT
        @cantidad_ventas = COUNT(DISTINCT v.id_venta),
        @facturacion_total =
            COALESCE(SUM(dv.cantidad * dv.precio_unitario), 0)
    FROM dbo.Empleado AS e
    LEFT JOIN dbo.Venta AS v
        ON e.id_empleado = v.id_empleado
    LEFT JOIN dbo.Detalle_Venta AS dv
        ON v.id_venta = dv.id_venta
    WHERE e.id_sucursal = @id_sucursal;

    -- Guardar resultado
    INSERT INTO @Resultados (
        ID_Sucursal,
        Sucursal,
        Cantidad_Ventas,
        Facturacion_Total
    )
    VALUES (
        @id_sucursal,
        @sucursal,
        @cantidad_ventas,
        @facturacion_total
    );

    -- Avanzar a la siguiente sucursal
    FETCH NEXT FROM cursor_ventas_sucursal
    INTO @id_sucursal, @sucursal;

END;

CLOSE cursor_ventas_sucursal;
DEALLOCATE cursor_ventas_sucursal;

-- Mostrar reporte final
SELECT *
FROM @Resultados
ORDER BY Facturacion_Total DESC;
GO
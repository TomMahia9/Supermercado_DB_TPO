/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CURSOR PARA DETECTAR PRODUCTOS CON STOCK BAJO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

DECLARE @id_producto INT;
DECLARE @producto VARCHAR(150);
DECLARE @sucursal VARCHAR(150);
DECLARE @cantidad INT;
DECLARE @limite_stock INT = 40;

DECLARE @Resultados TABLE (
    ID_Producto INT,
    Producto VARCHAR(150),
    Sucursal VARCHAR(150),
    Stock_Disponible INT
);

DECLARE cursor_stock_bajo CURSOR LOCAL FAST_FORWARD
FOR
    SELECT
        p.id_producto,
        p.nombre,
        s.nombre,
        ss.cantidad
    FROM dbo.Stock_Sucursal AS ss
    INNER JOIN dbo.Producto AS p
        ON ss.id_producto = p.id_producto
    INNER JOIN dbo.Sucursal AS s
        ON ss.id_sucursal = s.id_sucursal
    WHERE ss.cantidad < @limite_stock
    ORDER BY s.nombre, p.nombre;

OPEN cursor_stock_bajo;

FETCH NEXT FROM cursor_stock_bajo
INTO @id_producto, @producto, @sucursal, @cantidad;

WHILE @@FETCH_STATUS = 0
BEGIN

    INSERT INTO @Resultados (
        ID_Producto,
        Producto,
        Sucursal,
        Stock_Disponible
    )
    VALUES (
        @id_producto,
        @producto,
        @sucursal,
        @cantidad
    );

    FETCH NEXT FROM cursor_stock_bajo
    INTO @id_producto, @producto, @sucursal, @cantidad;

END;

CLOSE cursor_stock_bajo;
DEALLOCATE cursor_stock_bajo;

SELECT *
FROM @Resultados
ORDER BY Sucursal, Producto;
GO
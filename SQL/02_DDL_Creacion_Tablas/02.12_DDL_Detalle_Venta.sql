/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA DETALLE_VENTA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Detalle_Venta (
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(12,2) NOT NULL,

    CONSTRAINT PK_DetalleVenta
        PRIMARY KEY (id_venta, id_producto),

    CONSTRAINT FK_DetalleVenta_Venta
        FOREIGN KEY (id_venta)
        REFERENCES dbo.Venta(id_venta),

    CONSTRAINT FK_DetalleVenta_Producto
        FOREIGN KEY (id_producto)
        REFERENCES dbo.Producto(id_producto),

    CONSTRAINT CK_DetalleVenta_Cantidad
        CHECK (cantidad > 0),

    CONSTRAINT CK_DetalleVenta_Precio
        CHECK (precio_unitario > 0)
);
GO

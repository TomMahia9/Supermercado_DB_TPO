/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA PRODUCTO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Producto (
    id_producto INT IDENTITY(1,1) NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    descripcion VARCHAR(255) NULL,
    precio_venta DECIMAL(12,2) NOT NULL,
    id_categoria INT NOT NULL,

    CONSTRAINT PK_Producto
        PRIMARY KEY (id_producto),

    CONSTRAINT FK_Producto_Categoria
        FOREIGN KEY (id_categoria)
        REFERENCES dbo.Categoria(id_categoria),

    CONSTRAINT CK_Producto_PrecioVenta
        CHECK (precio_venta > 0)
);
GO

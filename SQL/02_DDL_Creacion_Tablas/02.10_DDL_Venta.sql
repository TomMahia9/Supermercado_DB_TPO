/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA VENTA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Venta (
    id_venta INT IDENTITY(1,1) NOT NULL,
    fecha DATETIME2 NOT NULL,
    id_empleado INT NOT NULL,
    id_cliente INT NULL,
    id_medio_pago INT NOT NULL,

    CONSTRAINT PK_Venta
        PRIMARY KEY (id_venta),

    CONSTRAINT FK_Venta_Empleado
        FOREIGN KEY (id_empleado)
        REFERENCES dbo.Empleado(id_empleado),

    CONSTRAINT FK_Venta_Cliente
        FOREIGN KEY (id_cliente)
        REFERENCES dbo.Cliente(id_cliente),

    CONSTRAINT FK_Venta_MedioPago
        FOREIGN KEY (id_medio_pago)
        REFERENCES dbo.Medio_Pago(id_medio_pago)
);
GO

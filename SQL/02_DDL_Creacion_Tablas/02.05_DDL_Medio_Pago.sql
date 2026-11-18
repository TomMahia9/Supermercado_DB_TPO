/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA MEDIO_PAGO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Medio_Pago (
    id_medio_pago INT IDENTITY(1,1) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NULL,

    CONSTRAINT PK_MedioPago
        PRIMARY KEY (id_medio_pago),

    CONSTRAINT UQ_MedioPago_Nombre
        UNIQUE (nombre)
);
GO

/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA CLIENTE
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Cliente (
    id_cliente INT IDENTITY(1,1) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    dni VARCHAR(20) NOT NULL,
    telefono VARCHAR(30) NULL,
    email VARCHAR(150) NULL,

    CONSTRAINT PK_Cliente
        PRIMARY KEY (id_cliente),

    CONSTRAINT UQ_Cliente_DNI
        UNIQUE (dni)
);
GO

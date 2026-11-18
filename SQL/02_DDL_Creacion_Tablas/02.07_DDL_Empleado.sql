/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA EMPLEADO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Empleado (
    id_empleado INT IDENTITY(1,1) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    dni VARCHAR(20) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    funcion VARCHAR(100) NOT NULL,
    id_sucursal INT NOT NULL,

    CONSTRAINT PK_Empleado
        PRIMARY KEY (id_empleado),

    CONSTRAINT UQ_Empleado_DNI
        UNIQUE (dni),

    CONSTRAINT FK_Empleado_Sucursal
        FOREIGN KEY (id_sucursal)
        REFERENCES dbo.Sucursal(id_sucursal)
);
GO

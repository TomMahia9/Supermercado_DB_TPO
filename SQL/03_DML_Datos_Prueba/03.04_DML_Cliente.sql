-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Cliente.

USE Supermercado_DB_TPO;
GO

INSERT INTO Cliente (nombre, apellido, dni, telefono, email)
VALUES
    ('Principe', 'Medina',
     '30.141.592', '11-2303-1001', 'elprincipepyrok@gmail.com'),

    ('Santiago', 'Puperallo',
     '32.653.589', '11-2303-2002', 'santipuperamdq@hotmail.com'),

    ('Franco', 'Budy',
     '34.793.238', '11-2303-3003', 'elreydelafigaza@gmail.com'),

    ('Rodrigo', 'Deller',
     '36.462.643', '11-2303-4004', 'rodrigaocompras@gmail.com'),

    ('Joaquin', 'Jucho',
     '38.383.279', '11-2303-5005', 'eljotelson@gmail.com'),

    ('Lucas', 'Babarini',
     '40.502.884', '11-2303-6006', 'elpelucas@hotmail.com');
GO
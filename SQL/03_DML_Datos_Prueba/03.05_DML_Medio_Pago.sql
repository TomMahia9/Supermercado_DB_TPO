-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Medio_Pago.

USE Supermercado_DB_TPO;
GO

INSERT INTO Medio_Pago (nombre, descripcion)
VALUES
    ('Efectivo',
     'Pago realizado con dinero en efectivo al momento de la compra.'),

    ('Billetera virtual',
     'Pago digital realizado mediante aplicaciones de pago, generalmente a través de códigos QR.'),

    ('Tarjeta de débito',
     'Pago electrónico mediante tarjeta de débito con cargo directo a una cuenta bancaria.'),

    ('Tarjeta de crédito',
     'Pago electrónico mediante tarjeta de crédito, sujeto a las condiciones de financiación del emisor.');
GO
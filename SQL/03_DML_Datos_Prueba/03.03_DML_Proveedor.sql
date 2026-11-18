-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Proveedor.

USE Supermercado_DB_TPO;
GO

INSERT INTO Proveedor (razon_social, cuit, telefono, email, direccion)
VALUES
    ('Arcor S.A.I.C.',
     '30-00000009-1',
     '011-9000-1001',
     'ventas@arcor.com',
     'Avenida Perito Moreno 2145, Bajo Flores'),

    ('Mastellone Hnos. S.A.',
     '30-00000009-2',
     '011-9000-2002',
     'comercial@mastellone.com',
     'Calle Brandsen 805, La Boca'),

    ('Coca-Cola FEMSA',
     '30-00000009-3',
     '011-9000-3003',
     'ventas@femsa.com',
     'Avenida La Plata 1700, Boedo'),

    ('Granja Tres Arroyos',
     '30-00000009-4',
     '011-9000-4004',
     'pedidos@granjatresarroyos.com',
     'Av. Presidente José Figueroa Alcorta 7597, Belgrano'),

    ('Unilever de Argentina S.A.',
     '30-00000009-5',
     '011-9000-5005',
     'proveedores@unilever.com',
     'Ricardo Enrique Bochini 751, Avellaneda'),

    ('Procter & Gamble Argentina',
     '30-00000009-6',
     '011-9000-6006',
     'ventasweb@pgarg.com',
     'Orestes Omar Corbatta 600, Avellaneda');
GO
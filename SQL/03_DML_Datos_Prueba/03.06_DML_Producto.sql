-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Producto.

USE Supermercado_DB_TPO;
GO

INSERT INTO Producto (nombre, descripcion, precio_venta, id_categoria)
VALUES
    ('Galletitas Chocolinas 170 g',
     'Galletitas dulces de chocolate marca Chocolinas.',
     2400.00, 1),

    ('Mermelada La Campagnola Durazno 454 g',
     'Mermelada de durazno en frasco.',
     3900.00, 1),

    ('Galletitas Sonrisas 118 g',
     'Galletitas dulces rellenas marca Bagley.',
     1800.00, 1),

    ('Leche La Serenísima Entera 1 L',
     'Leche entera larga vida en envase de un litro.',
     2100.00, 2),

    ('Yogur La Serenísima Frutilla 190 g',
     'Yogur sabor frutilla en presentación individual.',
     1700.00, 2),

    ('Manteca La Serenísima 200 g',
     'Manteca tradicional en paquete de 200 gramos.',
     4200.00, 2),

    ('Coca-Cola Original 2,25 L',
     'Gaseosa sabor cola en botella descartable.',
     4300.00, 3),

    ('Sprite Lima Limón 2,25 L',
     'Gaseosa sabor lima limón en botella descartable.',
     4100.00, 3),

    ('Fanta Naranja 2,25 L',
     'Gaseosa sabor naranja en botella descartable.',
     4100.00, 3),

    ('Pollo Entero Congelado 2 kg',
     'Pollo entero congelado de peso aproximado.',
     11500.00, 4),

    ('Suprema de Pollo Congelada 1 kg',
     'Cortes de pechuga de pollo congelados.',
     9900.00, 4),

    ('Patitas de Pollo Rebozadas 400 g',
     'Bocaditos de pollo rebozados congelados.',
     6200.00, 4),

    ('Detergente Cif Bioactive 500 ml',
     'Detergente líquido para lavado manual de vajilla.',
     2900.00, 5),

    ('Jabón Líquido Ala 800 ml',
     'Jabón líquido para lavado de ropa.',
     5400.00, 5),

    ('Limpiador Cif Crema 750 g',
     'Limpiador cremoso para superficies del hogar.',
     3700.00, 5),

    ('Shampoo Pantene 400 ml',
     'Shampoo para limpieza y cuidado del cabello.',
     7500.00, 6),

    ('Shampoo Head & Shoulders 375 ml',
     'Shampoo anticaspa para uso habitual.',
     8900.00, 6),

    ('Máquina de Afeitar Gillette Prestobarba 2 unidades',
     'Paquete de dos máquinas de afeitar descartables.',
     4900.00, 6);
GO
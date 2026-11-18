-- PROYECTO: Supermercado_DB_TPO
-- DESCRIPCION: Carga de datos de prueba en la tabla Categoria.

USE Supermercado_DB_TPO;
GO

INSERT INTO Categoria (nombre, descripcion)
VALUES
    ('Almacén',
     'Alimentos no perecederos como arroz, fideos, aceites, harinas, conservas y galletitas.'),

    ('Lácteos y refrigerados',
     'Leche, yogures, quesos, manteca y otros alimentos que requieren refrigeración.'),

    ('Bebidas',
     'Aguas, gaseosas, jugos y otras bebidas con o sin alcohol.'),

    ('Carnes y congelados',
     'Carnes, pollo, pescado, hamburguesas, helados y otros productos congelados.'),

    ('Limpieza del hogar',
     'Detergentes, lavandinas, desinfectantes y productos para la limpieza doméstica.'),

    ('Higiene y cuidado personal',
     'Shampoo, jabón, pasta dental, desodorantes y otros artículos de higiene personal.');
GO
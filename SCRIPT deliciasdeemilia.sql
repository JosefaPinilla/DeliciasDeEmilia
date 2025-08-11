CREATE TABLE categoria (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE producto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    categoria_id INT NOT NULL,
    foto_url VARCHAR(255),
    FOREIGN KEY (categoria_id) REFERENCES categoria(id)
);

CREATE TABLE prod_variante (
    id INT AUTO_INCREMENT PRIMARY KEY,
    producto_id INT NOT NULL,
    clasificacion ENUM('Azúcar', 'Alulosa') NOT NULL,
    FOREIGN KEY (producto_id) REFERENCES producto(id)
);

CREATE TABLE prod_var_precio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prod_variante_id INT NOT NULL,
    porcion ENUM('10','15','20','25','30','40','50','60') NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (prod_variante_id) REFERENCES prod_variante(id)
);

-- INSERT categorias orden alfabético
INSERT INTO categoria (nombre) VALUES
('dulce'),
('galleta'),
('kuchen'),
('personalizada'),
('pie'),
('queque'),
('tartaleta'),
('torta');

-- INSERT productos (tortas) orden alfabético
INSERT INTO producto (nombre, descripcion, categoria_id) VALUES
('Delicia Amapola', 'Bizcocho de vainilla con semillas de amapola, manjar casero, frambuesas naturales y cubierta de crema chantilly con semillas de amapola.', 1),
('Delicia Chocolate', 'Bizcochos de chocolate, relleno de mermelada de guinda, relleno de ganache de chocolate y cubierta de crema chantilly de chocolate con "drip" de chocolate.', 1),
('Delicia Durazno', 'Bizcocho de vainilla, manjar casero, crema pastelera casera de durazno y cubierta de crema chantilly.', 1),
('Delicia Helada', '', 1),
('Delicia Lúcuma manjar nuez', 'Bizcocho de vainilla, nuez, manjar casero, crema de lúcuma y nueces picadas.', 1),
('Delicia Oreo', 'Bizcocho de chocolate, manjar casero, galletas Oreo y cubierta de crema chantilly.', 1),
('Delicia Piña', 'Bizcocho de vainilla, manjar casero, crema pastelera casera de piña y cubierta de crema chantilly.', 1),
('Delicia Reina', 'Bizcocho de chocolate y vainilla, manjar casero, mermelada de frambuesa, crema pastelera, crema chantilly y cubierta de crema chantilly.', 1),
('Delicia Rogel', 'Finas hojarascas, manjar casero y cubierta de merengue suizo.', 1),
('Delicia Selva negra', 'Bizcocho de chocolate, crema chantilly, mermelada de guinda y cerezas marrasquino.', 1),
('Delicia Tres leches', 'Bizcocho de vainilla, remojo de tres leches, manjar casero, crema pastelera casera y cubierta de merengue suizo.', 1),
('Delicia de Yogurt', 'Bizcocho de vainilla, crema, yogurt, gelatina y cubierta de frutilla.', 1),
('Delicia Amor', 'Finas hojarascas, manjar casero, crema pastelera casera, crema chantilly, y frambuesas o frutillas.', 1);

-- INSERT variantes (Azúcar y Alulosa) para cada producto
INSERT INTO prod_variante (producto_id, clasificacion) VALUES
(1, 'Azúcar'), (1, 'Alulosa'),
(2, 'Azúcar'), (2, 'Alulosa'),
(3, 'Azúcar'), (3, 'Alulosa'),
(4, 'Azúcar'), (4, 'Alulosa'),
(5, 'Azúcar'), (5, 'Alulosa'),
(6, 'Azúcar'), (6, 'Alulosa'),
(7, 'Azúcar'), (7, 'Alulosa'),
(8, 'Azúcar'), (8, 'Alulosa'),
(9, 'Azúcar'), (9, 'Alulosa'),
(10, 'Azúcar'), (10, 'Alulosa'),
(11, 'Azúcar'), (11, 'Alulosa'),
(12, 'Azúcar'), (12, 'Alulosa');


-- Producto 1: Delicia Amapola
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(1, 10, 18000), (1, 15, 21000), (1, 20, 27000), (1, 25, 32000), (1, 30, 38000), (1, 40, 44000), (1, 50, 50000), (1, 60, 56000),
(2, 10, 21000), (2, 15, 24000), (2, 20, 30000), (2, 25, 35000), (2, 30, 41000), (2, 40, 47000), (2, 50, 53000), (2, 60, 59000);

-- Producto 2: Delicia Chocolate
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(3, 10, 19000), (3, 15, 23000), (3, 20, 29000), (3, 25, 35000), (3, 30, 41000), (3, 40, 47000), (3, 50, 53000), (3, 60, 59000),
(4, 10, 22000), (4, 15, 26000), (4, 20, 32000), (4, 25, 38000), (4, 30, 44000), (4, 40, 50000), (4, 50, 56000), (4, 60, 62000);

-- Producto 3: Delicia Durazno
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(5, 10, 17000), (5, 15, 20000), (5, 20, 26000), (5, 25, 31000), (5, 30, 36000), (5, 40, 41000), (5, 50, 47000), (5, 60, 53000),
(6, 10, 20000), (6, 15, 23000), (6, 20, 29000), (6, 25, 34000), (6, 30, 41000), (6, 40, 44000), (6, 50, 50000), (6, 60, 56000);

-- Producto 4: Delicia Helada
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(7, 10, 19000), (7, 15, 23000), (7, 20, 29000), (7, 25, 35000), (7, 30, 41000), (7, 40, 47000), (7, 50, 53000), (7, 60, 59000),
(8, 10, 22000), (8, 15, 26000), (8, 20, 32000), (8, 25, 38000), (8, 30, 44000), (8, 40, 50000), (8, 50, 56000), (8, 60, 62000);

-- Producto 5: Delicia Lúcuma manjar nuez
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(9, 10, 18000), (9, 15, 21000), (9, 20, 27000), (9, 25, 32000), (9, 30, 38000), (9, 40, 44000), (9, 50, 50000), (9, 60, 56000),
(10, 10, 21000), (10, 15, 24000), (10, 20, 30000), (10, 25, 35000), (10, 30, 41000), (10, 40, 47000), (10, 50, 53000), (10, 60, 59000);

-- Producto 6: Delicia Oreo
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(11, 10, 17000), (11, 15, 20000), (11, 20, 26000), (11, 25, 31000), (11, 30, 37000), (11, 40, 43000), (11, 50, 49000), (11, 60, 55000),
(12, 10, 20000), (12, 15, 23000), (12, 20, 29000), (12, 25, 34000), (12, 30, 41000), (12, 40, 44000), (12, 50, 50000), (12, 60, 56000);

-- Producto 7: Delicia Piña
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(13, 10, 18000), (13, 15, 21000), (13, 20, 27000), (13, 25, 32000), (13, 30, 38000), (13, 40, 44000), (13, 50, 50000), (13, 60, 56000),
(14, 10, 21000), (14, 15, 24000), (14, 20, 30000), (14, 25, 35000), (14, 30, 41000), (14, 40, 47000), (14, 50, 53000), (14, 60, 59000);

-- Producto 8: Delicia Reina
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(15, 10, 21000), (15, 15, 25000), (15, 20, 31000), (15, 25, 37000), (15, 30, 43000), (15, 40, 50000), (15, 50, 56000), (15, 60, 65000),
(16, 10, 24000), (16, 15, 28000), (16, 20, 34000), (16, 25, 40000), (16, 30, 46000), (16, 40, 53000), (16, 50, 59000), (16, 60, 68000);

-- Producto 9: Delicia Rogel
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(17, 10, 19000), (17, 15, 23000), (17, 20, 26000), (17, 25, 30000), (17, 30, 35000), (17, 40, 41000), (17, 50, 47000), (17, 60, 53000),
(18, 10, 22000), (18, 15, 26000), (18, 20, 29000), (18, 25, 33000), (18, 30, 38000), (18, 40, 44000), (18, 50, 50000), (18, 60, 56000);

-- Producto 10: Delicia Selva negra
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(19, 10, 18000), (19, 15, 21000), (19, 20, 27000), (19, 25, 33000), (19, 30, 39000), (19, 40, 45000), (19, 50, 51000), (19, 60, 57000),
(20, 10, 21000), (20, 15, 24000), (20, 20, 30000), (20, 25, 36000), (20, 30, 42000), (20, 40, 48000), (20, 50, 54000), (20, 60, 60000);

-- Producto 11: Delicia Tres leches
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(21, 10, 18000), (21, 15, 21000), (21, 20, 27000), (21, 25, 33000), (21, 30, 39000), (21, 40, 45000), (21, 50, 51000), (21, 60, 57000),
(22, 10, 21000), (22, 15, 24000), (22, 20, 30000), (22, 25, 36000), (22, 30, 42000), (22, 40, 48000), (22, 50, 54000), (22, 60, 60000);

-- Producto 12: Delicia de Yogurt
INSERT INTO prod_var_precio (producto_variante_id, porcion, precio) VALUES
(23, 10, 12000), (23, 15, 14000), (23, 20, 16000), (23, 25, 19000),
(24, 10, 15000), (24, 15, 17000), (24, 20, 19000), (24, 25, 22000);

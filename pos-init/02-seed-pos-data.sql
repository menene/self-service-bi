-- =====================================================
-- TECHSTORE POS DATABASE - DATA SEEDER
-- 6 meses de datos (Mayo 2024 - Octubre 2024)
-- =====================================================

USE techstore_pos;

-- =====================================================
-- PROVEEDORES
-- =====================================================
INSERT INTO suppliers (company_name, contact_name, email, phone, country, payment_terms) VALUES
('Tech Distributors Inc', 'John Smith', 'john@techdist.com', '+502-2345-6789', 'USA', 30),
('Global Electronics SA', 'Maria Garcia', 'maria@globalelec.com', '+502-2345-6790', 'Guatemala', 45),
('Asian Tech Imports', 'Li Wei', 'li@asiantech.com', '+86-123-456-789', 'China', 60),
('Euro Components Ltd', 'Hans Mueller', 'hans@eurocomp.de', '+49-123-456-789', 'Germany', 30),
('Latin America Tech', 'Carlos Ruiz', 'carlos@latech.com', '+502-2345-6791', 'Guatemala', 15);

-- =====================================================
-- PRODUCTOS (50 productos)
-- =====================================================
INSERT INTO products (sku, product_name, category, brand, cost_price, retail_price, stock_quantity, min_stock_level, supplier_id) VALUES
-- Laptops
('LAP-DELL-001', 'Dell XPS 13 i7 16GB', 'Laptops', 'Dell', 8500.00, 12500.00, 45, 5, 1),
('LAP-DELL-002', 'Dell Inspiron 15 i5 8GB', 'Laptops', 'Dell', 5200.00, 7499.00, 60, 10, 1),
('LAP-HP-001', 'HP Pavilion 15 i5 8GB', 'Laptops', 'HP', 5500.00, 7999.00, 55, 10, 1),
('LAP-HP-002', 'HP Envy 17 i7 16GB', 'Laptops', 'HP', 9500.00, 13999.00, 30, 5, 1),
('LAP-MAC-001', 'MacBook Air M2 256GB', 'Laptops', 'Apple', 9000.00, 13999.00, 25, 5, 1),
('LAP-MAC-002', 'MacBook Pro M2 512GB', 'Laptops', 'Apple', 15000.00, 21999.00, 15, 3, 1),
('LAP-LEN-001', 'Lenovo ThinkPad X1 i7', 'Laptops', 'Lenovo', 8800.00, 12999.00, 35, 5, 3),
('LAP-ASUS-001', 'ASUS ROG Strix G15', 'Laptops', 'ASUS', 11000.00, 15999.00, 20, 5, 3),
('LAP-ACER-001', 'Acer Aspire 5 i5', 'Laptops', 'Acer', 4500.00, 6499.00, 70, 15, 3),
('LAP-MSI-001', 'MSI GF63 Gaming i5', 'Laptops', 'MSI', 6500.00, 9299.00, 40, 8, 3),

-- Smartphones
('PHO-IPH-001', 'iPhone 15 Pro 256GB', 'Smartphones', 'Apple', 7200.00, 10999.00, 80, 15, 1),
('PHO-IPH-002', 'iPhone 15 128GB', 'Smartphones', 'Apple', 5500.00, 8499.00, 100, 20, 1),
('PHO-IPH-003', 'iPhone 14 128GB', 'Smartphones', 'Apple', 4800.00, 7299.00, 90, 15, 1),
('PHO-SAM-001', 'Samsung Galaxy S24 Ultra', 'Smartphones', 'Samsung', 6800.00, 9999.00, 95, 20, 2),
('PHO-SAM-002', 'Samsung Galaxy S24', 'Smartphones', 'Samsung', 5200.00, 7699.00, 110, 20, 2),
('PHO-SAM-003', 'Samsung Galaxy A54', 'Smartphones', 'Samsung', 2800.00, 4299.00, 150, 30, 2),
('PHO-XIA-001', 'Xiaomi 13 Pro 512GB', 'Smartphones', 'Xiaomi', 4500.00, 6499.00, 120, 25, 3),
('PHO-XIA-002', 'Xiaomi Redmi Note 13', 'Smartphones', 'Xiaomi', 1800.00, 2799.00, 200, 40, 3),
('PHO-MOT-001', 'Motorola Edge 40', 'Smartphones', 'Motorola', 3200.00, 4899.00, 85, 15, 2),
('PHO-OPP-001', 'OPPO Find X6', 'Smartphones', 'OPPO', 4800.00, 6999.00, 70, 15, 3),

-- Accesorios
('ACC-LOG-001', 'Logitech MX Master 3S', 'Accesorios', 'Logitech', 550.00, 899.00, 180, 30, 4),
('ACC-LOG-002', 'Logitech MX Keys', 'Accesorios', 'Logitech', 750.00, 1199.00, 150, 25, 4),
('ACC-APP-001', 'AirPods Pro 2da Gen', 'Accesorios', 'Apple', 1400.00, 2199.00, 120, 20, 1),
('ACC-APP-002', 'AirPods 3ra Gen', 'Accesorios', 'Apple', 1100.00, 1699.00, 140, 25, 1),
('ACC-SAM-001', 'Samsung Galaxy Buds2 Pro', 'Accesorios', 'Samsung', 900.00, 1399.00, 160, 30, 2),
('ACC-ANK-001', 'Anker PowerCore 20000mAh', 'Accesorios', 'Anker', 280.00, 449.00, 250, 50, 5),
('ACC-BEL-001', 'Belkin USB-C Hub 7 en 1', 'Accesorios', 'Belkin', 350.00, 549.00, 200, 40, 4),
('ACC-RAZ-001', 'Razer DeathAdder V3', 'Accesorios', 'Razer', 420.00, 649.00, 130, 25, 4),
('ACC-COR-001', 'Corsair K70 RGB', 'Accesorios', 'Corsair', 950.00, 1499.00, 90, 20, 4),
('ACC-HYP-001', 'HyperX Cloud II', 'Accesorios', 'HyperX', 580.00, 899.00, 110, 20, 4),

-- Monitores
('MON-LG-001', 'Monitor LG 27" 4K UHD', 'Monitores', 'LG', 2200.00, 3499.00, 65, 10, 2),
('MON-LG-002', 'Monitor LG 32" UltraWide', 'Monitores', 'LG', 3500.00, 5299.00, 40, 8, 2),
('MON-SAM-001', 'Monitor Samsung 32" Curved', 'Monitores', 'Samsung', 2800.00, 4299.00, 55, 10, 2),
('MON-DELL-001', 'Dell UltraSharp 27" 4K', 'Monitores', 'Dell', 3200.00, 4899.00, 45, 8, 1),
('MON-ASUS-001', 'ASUS ROG 27" 165Hz', 'Monitores', 'ASUS', 2900.00, 4499.00, 50, 10, 3),
('MON-BEN-001', 'BenQ 24" IPS', 'Monitores', 'BenQ', 1400.00, 2199.00, 80, 15, 4),

-- Tablets
('TAB-APP-001', 'iPad Pro 12.9" 256GB', 'Tablets', 'Apple', 8500.00, 12999.00, 35, 8, 1),
('TAB-APP-002', 'iPad Air 10.9" 128GB', 'Tablets', 'Apple', 4800.00, 7299.00, 50, 10, 1),
('TAB-SAM-001', 'Samsung Galaxy Tab S9', 'Tablets', 'Samsung', 4200.00, 6499.00, 60, 12, 2),
('TAB-SAM-002', 'Samsung Galaxy Tab A8', 'Tablets', 'Samsung', 1800.00, 2799.00, 90, 20, 2),

-- Impresoras
('IMP-HP-001', 'HP LaserJet Pro M404dn', 'Impresoras', 'HP', 2800.00, 4299.00, 30, 5, 1),
('IMP-EPS-001', 'Epson EcoTank L3250', 'Impresoras', 'Epson', 1800.00, 2799.00, 45, 10, 4),
('IMP-CAN-001', 'Canon PIXMA G3270', 'Impresoras', 'Canon', 1600.00, 2499.00, 50, 10, 4),

-- Almacenamiento
('STO-SAN-001', 'SanDisk SSD 1TB', 'Almacenamiento', 'SanDisk', 650.00, 999.00, 150, 30, 5),
('STO-WD-001', 'WD My Passport 4TB', 'Almacenamiento', 'Western Digital', 850.00, 1299.00, 120, 25, 5),
('STO-SEA-001', 'Seagate Backup Plus 5TB', 'Almacenamiento', 'Seagate', 950.00, 1499.00, 100, 20, 5),
('STO-SAM-001', 'Samsung T7 SSD 2TB', 'Almacenamiento', 'Samsung', 1400.00, 2199.00, 80, 15, 2),
('STO-CRU-001', 'Crucial P5 NVMe 1TB', 'Almacenamiento', 'Crucial', 780.00, 1199.00, 110, 20, 5);

-- =====================================================
-- TIENDAS
-- =====================================================
INSERT INTO stores (store_name, zone, manager_name, phone, opening_date) VALUES
('TechStore Zona 10', 'Zona 10', 'Carlos Méndez', '+502-2345-1001', '2020-01-15'),
('TechStore Zona 15', 'Zona 15', 'Ana Rodriguez', '+502-2345-1002', '2021-03-20'),
('TechStore Carretera a El Salvador', 'Carretera a El Salvador', 'Luis Morales', '+502-2345-1003', '2021-08-10'),
('TechStore Pradera Zona 11', 'Zona 11', 'Patricia López', '+502-2345-1004', '2022-05-01'),
('TechStore Cayalá', 'Cayalá', 'Roberto Chen', '+502-2345-1005', '2023-02-14');

-- =====================================================
-- VENDEDORES (3 por tienda)
-- =====================================================
INSERT INTO salespersons (full_name, store_id, hire_date, commission_rate, is_active) VALUES
-- Zona 10
('Juan Pérez', 1, '2020-02-01', 3.50, TRUE),
('María González', 1, '2020-03-15', 3.50, TRUE),
('Roberto Silva', 1, '2021-01-10', 3.00, TRUE),
-- Zona 15
('Pedro Ramírez', 2, '2021-04-01', 3.00, TRUE),
('Sofia Martinez', 2, '2021-05-10', 3.00, TRUE),
('Carmen Flores', 2, '2022-01-15', 2.50, TRUE),
-- Carretera a El Salvador
('Diego Hernández', 3, '2021-09-01', 3.00, TRUE),
('Lucia Castillo', 3, '2022-01-15', 2.50, TRUE),
('Fernando López', 3, '2022-06-20', 2.50, TRUE),
-- Pradera
('Miguel Torres', 4, '2022-06-01', 2.50, TRUE),
('Andrea Santos', 4, '2022-07-20', 2.50, TRUE),
('Gabriela Morales', 4, '2023-01-10', 2.00, TRUE),
-- Cayalá
('Jorge Valdez', 5, '2023-03-01', 2.00, TRUE),
('Elena Ruiz', 5, '2023-04-15', 2.00, TRUE),
('Daniel Castro', 5, '2023-08-01', 2.00, TRUE);

-- =====================================================
-- CLIENTES (100 clientes mixtos)
-- =====================================================
INSERT INTO customers (customer_name, customer_type, nit, email, phone, registration_date, loyalty_points) VALUES
-- Clientes Individuales (70)
('Juan Carlos López', 'Individual', 'CF', 'jclopez@gmail.com', '+502-5555-0001', '2023-01-10', 450),
('María Elena Paz', 'Individual', '12345678', 'mepaz@hotmail.com', '+502-5555-0002', '2023-02-15', 320),
('Roberto Mendez', 'Individual', '98765432', 'rmendez@yahoo.com', '+502-5555-0003', '2023-03-01', 580),
('Ana Sofia Ruiz', 'Individual', 'CF', 'asruiz@gmail.com', '+502-5555-0004', '2023-05-20', 195),
('Carlos Morales', 'Individual', '33445566', 'cmorales@outlook.com', '+502-5555-0005', '2023-07-12', 240),
('Lucia Fernandez', 'Individual', 'CF', 'lfernandez@gmail.com', '+502-5555-0006', '2023-08-05', 380),
('Pedro Martinez', 'Individual', '11223344', 'pmartinez@yahoo.com', '+502-5555-0007', '2023-09-18', 290),
('Sofia Chen', 'Individual', 'CF', 'schen@outlook.com', '+502-5555-0008', '2023-10-22', 510),
('Diego Ramirez', 'Individual', '55667788', 'dramirez@gmail.com', '+502-5555-0009', '2024-01-14', 425),
('Carmen Valdez', 'Individual', 'CF', 'cvaldez@hotmail.com', '+502-5555-0010', '2024-02-08', 360),
('Miguel Santos', 'Individual', '99887766', 'msantos@gmail.com', '+502-5555-0011', '2024-03-12', 275),
('Patricia Flores', 'Individual', 'CF', 'pflores@yahoo.com', '+502-5555-0012', '2024-04-05', 190),
('Jorge Torres', 'Individual', '44556677', 'jtorres@gmail.com', '+502-5555-0013', '2024-01-20', 520),
('Andrea Lopez', 'Individual', 'CF', 'alopez@outlook.com', '+502-5555-0014', '2024-02-25', 310),
('Fernando Diaz', 'Individual', '22334455', 'fdiaz@gmail.com', '+502-5555-0015', '2024-03-30', 445),
('Gabriela Herrera', 'Individual', 'CF', 'gherrera@hotmail.com', '+502-5555-0016', '2024-01-15', 235),
('Ricardo Castillo', 'Individual', '66778899', 'rcastillo@gmail.com', '+502-5555-0017', '2024-02-18', 390),
('Monica Reyes', 'Individual', 'CF', 'mreyes@yahoo.com', '+502-5555-0018', '2024-03-22', 475),
('Alberto Guzman', 'Individual', '77889900', 'aguzman@gmail.com', '+502-5555-0019', '2024-04-10', 340),
('Isabella Jimenez', 'Individual', 'CF', 'ijimenez@outlook.com', '+502-5555-0020', '2024-01-28', 265),
('Francisco Vargas', 'Individual', '88990011', 'fvargas@gmail.com', '+502-5555-0021', '2023-11-15', 615),
('Valentina Cruz', 'Individual', 'CF', 'vcruz@hotmail.com', '+502-5555-0022', '2023-12-20', 540),
('Sebastian Ortiz', 'Individual', '99001122', 'sortiz@gmail.com', '+502-5555-0023', '2024-01-08', 420),
('Camila Rojas', 'Individual', 'CF', 'crojas@yahoo.com', '+502-5555-0024', '2024-02-12', 355),
('Mateo Silva', 'Individual', '10111213', 'msilva@gmail.com', '+502-5555-0025', '2024-03-16', 490),
('Daniela Mora', 'Individual', 'CF', 'dmora@outlook.com', '+502-5555-0026', '2024-01-22', 305),
('Lucas Navarro', 'Individual', '14151617', 'lnavarro@gmail.com', '+502-5555-0027', '2024-02-26', 435),
('Emma Pena', 'Individual', 'CF', 'epena@hotmail.com', '+502-5555-0028', '2024-03-31', 370),
('Benjamin Soto', 'Individual', '18192021', 'bsoto@gmail.com', '+502-5555-0029', '2024-01-12', 520),
('Mia Delgado', 'Individual', 'CF', 'mdelgado@yahoo.com', '+502-5555-0030', '2024-02-16', 285),
('Santiago Vega', 'Individual', '22232425', 'svega@gmail.com', '+502-5555-0031', '2024-03-20', 460),
('Victoria Campos', 'Individual', 'CF', 'vcampos@outlook.com', '+502-5555-0032', '2024-01-25', 325),
('Emilio Mendoza', 'Individual', '26272829', 'emendoza@gmail.com', '+502-5555-0033', '2024-02-29', 395),
('Luna Castro', 'Individual', 'CF', 'lcastro@hotmail.com', '+502-5555-0034', '2024-03-24', 435),
('Oliver Ramos', 'Individual', '30313233', 'oramos@gmail.com', '+502-5555-0035', '2024-01-18', 510),
('Zoe Aguilar', 'Individual', 'CF', 'zaguilar@yahoo.com', '+502-5555-0036', '2024-02-22', 275),
('Noah Medina', 'Individual', '34353637', 'nmedina@gmail.com', '+502-5555-0037', '2024-03-26', 445),
('Avril Nunez', 'Individual', 'CF', 'anunez@outlook.com', '+502-5555-0038', '2024-01-14', 340),
('Liam Cordova', 'Individual', '38394041', 'lcordova@gmail.com', '+502-5555-0039', '2024-02-18', 380),
('Emma Rivera', 'Individual', 'CF', 'erivera@hotmail.com', '+502-5555-0040', '2024-03-28', 495),
('Ethan Fuentes', 'Individual', '42434445', 'efuentes@gmail.com', '+502-5555-0041', '2023-10-10', 685),
('Sophia Salazar', 'Individual', 'CF', 'ssalazar@yahoo.com', '+502-5555-0042', '2023-11-22', 595),
('Mason Carrillo', 'Individual', '46474849', 'mcarrillo@gmail.com', '+502-5555-0043', '2023-12-15', 530),
('Ava Sandoval', 'Individual', 'CF', 'asandoval@outlook.com', '+502-5555-0044', '2024-01-19', 425),
('William Ibarra', 'Individual', '50515253', 'wibarra@gmail.com', '+502-5555-0045', '2024-02-23', 365),
('Harper Molina', 'Individual', 'CF', 'hmolina@hotmail.com', '+502-5555-0046', '2024-03-27', 480),
('James Velasquez', 'Individual', '54555657', 'jvelasquez@gmail.com', '+502-5555-0047', '2024-01-16', 405),
('Charlotte Dominguez', 'Individual', 'CF', 'cdominguez@yahoo.com', '+502-5555-0048', '2024-02-20', 340),
('Alexander Pacheco', 'Individual', '58596061', 'apacheco@gmail.com', '+502-5555-0049', '2024-03-25', 510),
('Amelia Estrada', 'Individual', 'CF', 'aestrada@outlook.com', '+502-5555-0050', '2024-01-11', 295),
('Daniel Contreras', 'Individual', '62636465', 'dcontreras@gmail.com', '+502-5555-0051', '2024-02-15', 455),
('Evelyn Luna', 'Individual', 'CF', 'eluna@hotmail.com', '+502-5555-0052', '2024-03-19', 375),
('Michael Duarte', 'Individual', '66676869', 'mduarte@gmail.com', '+502-5555-0053', '2024-01-23', 520),
('Abigail Paredes', 'Individual', 'CF', 'aparedes@yahoo.com', '+502-5555-0054', '2024-02-27', 290),
('Elijah Miranda', 'Individual', '70717273', 'emiranda@gmail.com', '+502-5555-0055', '2024-03-23', 465),
('Emily Gallardo', 'Individual', 'CF', 'egallardo@outlook.com', '+502-5555-0056', '2024-01-17', 335),
('Matthew Arce', 'Individual', '74757677', 'marce@gmail.com', '+502-5555-0057', '2024-02-21', 395),
('Elizabeth Robles', 'Individual', 'CF', 'erobles@hotmail.com', '+502-5555-0058', '2024-03-29', 475),
('Aiden Montes', 'Individual', '78798081', 'amontes@gmail.com', '+502-5555-0059', '2024-01-13', 420),
('Mila Benitez', 'Individual', 'CF', 'mbenitez@yahoo.com', '+502-5555-0060', '2024-02-17', 360),
('Joseph Figueroa', 'Individual', '82838485', 'jfigueroa@gmail.com', '+502-5555-0061', '2024-03-21', 505),
('Ella Valencia', 'Individual', 'CF', 'evalencia@outlook.com', '+502-5555-0062', '2024-01-26', 275),
('David Ponce', 'Individual', '86878889', 'dponce@gmail.com', '+502-5555-0063', '2024-02-28', 440),
('Scarlett Quintero', 'Individual', 'CF', 'squintero@hotmail.com', '+502-5555-0064', '2024-03-30', 385),
('Samuel Avila', 'Individual', '90919293', 'savila@gmail.com', '+502-5555-0065', '2024-01-15', 515),
('Grace Mejia', 'Individual', 'CF', 'gmejia@yahoo.com', '+502-5555-0066', '2024-02-19', 310),
('Henry Caballero', 'Individual', '94959697', 'hcaballero@gmail.com', '+502-5555-0067', '2024-03-24', 470),
('Chloe Villalobos', 'Individual', 'CF', 'cvillalobos@outlook.com', '+502-5555-0068', '2024-01-21', 345),
('Owen Rosales', 'Individual', '98990001', 'orosales@gmail.com', '+502-5555-0069', '2024-02-25', 410),
('Lily Escobar', 'Individual', 'CF', 'lescobar@hotmail.com', '+502-5555-0070', '2024-03-28', 485),

-- Clientes Empresariales (30)
('Tech Solutions GT', 'Business', '87654321-1', 'compras@techsolutions.gt', '+502-2345-6700', '2022-06-20', 2500),
('Corporación XYZ', 'Business', '11223344-5', 'adquisiciones@xyz.com', '+502-2345-6701', '2022-08-15', 3200),
('Empresas ABC SA', 'Business', '55667788-9', 'ventas@abc.com.gt', '+502-2345-6702', '2021-11-10', 4800),
('Global Services', 'Business', '99887766-3', 'compras@global.com', '+502-2345-6703', '2022-04-05', 3900),
('Universidad del Valle', 'Business', '44556677-7', 'adquisiciones@uvg.edu.gt', '+502-2345-6704', '2020-09-01', 8500),
('Banco Industrial', 'Business', '22334455-8', 'ti@bi.com.gt', '+502-2345-6705', '2021-03-15', 7200),
('Constructora Maya', 'Business', '66778899-2', 'admin@constmaya.com', '+502-2345-6706', '2022-01-20', 3400),
('Hospital San Juan', 'Business', '33445566-4', 'compras@hsj.gt', '+502-2345-6707', '2021-07-12', 5600),
('Grupo Financiero SA', 'Business', '77889900-6', 'sistemas@gfsa.com', '+502-2345-6708', '2020-11-25', 6800),
('Call Center Plus', 'Business', '88990011-7', 'operaciones@ccplus.com', '+502-2345-6709', '2022-02-18', 4100),
('Inmobiliaria Capital', 'Business', '99001122-9', 'ventas@inmocapital.gt', '+502-2345-6710', '2021-09-30', 2900),
('Agencia Creativa', 'Business', '10111213-1', 'produccion@creativa.com', '+502-2345-6711', '2022-05-14', 3700),
('Telecomunicaciones GT', 'Business', '14151617-3', 'compras@telecom.gt', '+502-2345-6712', '2020-12-08', 9200),
('Distribuidora Nacional', 'Business', '18192021-5', 'logistica@distnac.com', '+502-2345-6713', '2021-04-22', 5400),
('Seguros del País', 'Business', '22232425-7', 'ti@seguros.com.gt', '+502-2345-6714', '2022-03-16', 4600),
('Editorial Universitaria', 'Business', '26272829-9', 'admin@editorial.edu.gt', '+502-2345-6715', '2021-06-11', 3100),
('Laboratorios Medicos', 'Business', '30313233-2', 'gerencia@labmed.com', '+502-2345-6716', '2022-07-25', 5800),
('Cadena de Farmacias', 'Business', '34353637-4', 'compras@farmacias.gt', '+502-2345-6717', '2021-10-19', 6500),
('Instituto Técnico', 'Business', '38394041-6', 'sistemas@instec.edu.gt', '+502-2345-6718', '2020-08-14', 7800),
('Operadora Turistica', 'Business', '42434445-8', 'admin@turismo.com.gt', '+502-2345-6719', '2022-04-30', 2700),
('Auditoría y Consultoria', 'Business', '46474849-1', 'soporte@auditcons.com', '+502-2345-6720', '2021-12-05', 4300),
('Transporte Logístico', 'Business', '50515253-3', 'operaciones@translog.gt', '+502-2345-6721', '2022-06-28', 3600),
('Servicios Legales', 'Business', '54555657-5', 'administracion@legal.com', '+502-2345-6722', '2021-05-17', 2800),
('Arquitectos Asociados', 'Business', '58596061-7', 'proyectos@arqasoc.com', '+502-2345-6723', '2022-08-12', 3300),
('Empresa de Seguridad', 'Business', '62636465-9', 'recursos@seguridad.gt', '+502-2345-6724', '2021-11-23', 5100),
('Centro Médico Avanzado', 'Business', '66676869-2', 'compras@medavanz.com', '+502-2345-6725', '2020-10-07', 8900),
('Tecnología Industrial', 'Business', '70717273-4', 'ventas@tecind.com.gt', '+502-2345-6726', '2022-01-14', 4700),
('Academia de Idiomas', 'Business', '74757677-6', 'direccion@academia.edu.gt', '+502-2345-6727', '2021-08-26', 3500),
('Hotel Boutique Premium', 'Business', '78798081-8', 'gerencia@hotelpremium.gt', '+502-2345-6728', '2022-09-19', 6300),
('Centro de Investigación', 'Business', '82838485-1', 'admin@investiga.org.gt', '+502-2345-6729', '2020-07-03', 9700);

-- =====================================================
-- VENTAS POS
-- Generando aproximadamente 3000-3500 ventas en 6 meses
-- Mayo a Octubre 2024
-- =====================================================

-- MAYO 2024 (500 ventas aprox)
INSERT INTO pos_sales (sale_date, store_id, product_id, customer_id, salesperson_id, quantity, unit_price, discount_percentage, subtotal, tax, total, payment_method)
SELECT 
    DATE_ADD('2024-05-01', INTERVAL FLOOR(RAND() * 31) DAY) + INTERVAL FLOOR(RAND() * 12) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as sale_date,
    FLOOR(1 + RAND() * 5) as store_id,
    FLOOR(1 + RAND() * 50) as product_id,
    CASE WHEN RAND() > 0.3 THEN FLOOR(1 + RAND() * 100) ELSE NULL END as customer_id,
    ((FLOOR(1 + RAND() * 5) - 1) * 3) + FLOOR(1 + RAND() * 3) as salesperson_id,
    FLOOR(1 + RAND() * 5) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.7 THEN FLOOR(RAND() * 15) ELSE 0 END as discount_percentage,
    0 as subtotal,
    0 as tax,
    0 as total,
    ELT(FLOOR(1 + RAND() * 4), 'Cash', 'Card', 'Transfer', 'Credit') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) t3
LIMIT 500;

-- Update prices and calculate totals for May
UPDATE pos_sales ps
JOIN products p ON ps.product_id = p.product_id
SET 
    ps.unit_price = p.retail_price,
    ps.subtotal = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100), 2),
    ps.tax = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 0.12, 2),
    ps.total = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 1.12, 2)
WHERE ps.sale_date >= '2024-05-01' AND ps.sale_date < '2024-06-01';

-- JUNIO 2024 (550 ventas aprox)
INSERT INTO pos_sales (sale_date, store_id, product_id, customer_id, salesperson_id, quantity, unit_price, discount_percentage, subtotal, tax, total, payment_method)
SELECT 
    DATE_ADD('2024-06-01', INTERVAL FLOOR(RAND() * 30) DAY) + INTERVAL FLOOR(RAND() * 12) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as sale_date,
    FLOOR(1 + RAND() * 5) as store_id,
    FLOOR(1 + RAND() * 50) as product_id,
    CASE WHEN RAND() > 0.3 THEN FLOOR(1 + RAND() * 100) ELSE NULL END as customer_id,
    ((FLOOR(1 + RAND() * 5) - 1) * 3) + FLOOR(1 + RAND() * 3) as salesperson_id,
    FLOOR(1 + RAND() * 5) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.7 THEN FLOOR(RAND() * 15) ELSE 0 END as discount_percentage,
    0 as subtotal,
    0 as tax,
    0 as total,
    ELT(FLOOR(1 + RAND() * 4), 'Cash', 'Card', 'Transfer', 'Credit') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6) t3
LIMIT 550;

UPDATE pos_sales ps
JOIN products p ON ps.product_id = p.product_id
SET 
    ps.unit_price = p.retail_price,
    ps.subtotal = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100), 2),
    ps.tax = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 0.12, 2),
    ps.total = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 1.12, 2)
WHERE ps.sale_date >= '2024-06-01' AND ps.sale_date < '2024-07-01';

-- JULIO 2024 (600 ventas aprox)
INSERT INTO pos_sales (sale_date, store_id, product_id, customer_id, salesperson_id, quantity, unit_price, discount_percentage, subtotal, tax, total, payment_method)
SELECT 
    DATE_ADD('2024-07-01', INTERVAL FLOOR(RAND() * 31) DAY) + INTERVAL FLOOR(RAND() * 12) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as sale_date,
    FLOOR(1 + RAND() * 5) as store_id,
    FLOOR(1 + RAND() * 50) as product_id,
    CASE WHEN RAND() > 0.3 THEN FLOOR(1 + RAND() * 100) ELSE NULL END as customer_id,
    ((FLOOR(1 + RAND() * 5) - 1) * 3) + FLOOR(1 + RAND() * 3) as salesperson_id,
    FLOOR(1 + RAND() * 6) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.65 THEN FLOOR(RAND() * 20) ELSE 0 END as discount_percentage,
    0 as subtotal,
    0 as tax,
    0 as total,
    ELT(FLOOR(1 + RAND() * 4), 'Cash', 'Card', 'Transfer', 'Credit') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6) t3
LIMIT 600;

UPDATE pos_sales ps
JOIN products p ON ps.product_id = p.product_id
SET 
    ps.unit_price = p.retail_price,
    ps.subtotal = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100), 2),
    ps.tax = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 0.12, 2),
    ps.total = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 1.12, 2)
WHERE ps.sale_date >= '2024-07-01' AND ps.sale_date < '2024-08-01';

-- AGOSTO 2024 (650 ventas aprox)
INSERT INTO pos_sales (sale_date, store_id, product_id, customer_id, salesperson_id, quantity, unit_price, discount_percentage, subtotal, tax, total, payment_method)
SELECT 
    DATE_ADD('2024-08-01', INTERVAL FLOOR(RAND() * 31) DAY) + INTERVAL FLOOR(RAND() * 12) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as sale_date,
    FLOOR(1 + RAND() * 5) as store_id,
    FLOOR(1 + RAND() * 50) as product_id,
    CASE WHEN RAND() > 0.3 THEN FLOOR(1 + RAND() * 100) ELSE NULL END as customer_id,
    ((FLOOR(1 + RAND() * 5) - 1) * 3) + FLOOR(1 + RAND() * 3) as salesperson_id,
    FLOOR(1 + RAND() * 6) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.65 THEN FLOOR(RAND() * 20) ELSE 0 END as discount_percentage,
    0 as subtotal,
    0 as tax,
    0 as total,
    ELT(FLOOR(1 + RAND() * 4), 'Cash', 'Card', 'Transfer', 'Credit') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7) t3
LIMIT 650;

UPDATE pos_sales ps
JOIN products p ON ps.product_id = p.product_id
SET 
    ps.unit_price = p.retail_price,
    ps.subtotal = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100), 2),
    ps.tax = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 0.12, 2),
    ps.total = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 1.12, 2)
WHERE ps.sale_date >= '2024-08-01' AND ps.sale_date < '2024-09-01';

-- SEPTIEMBRE 2024 (700 ventas aprox)
INSERT INTO pos_sales (sale_date, store_id, product_id, customer_id, salesperson_id, quantity, unit_price, discount_percentage, subtotal, tax, total, payment_method)
SELECT 
    DATE_ADD('2024-09-01', INTERVAL FLOOR(RAND() * 30) DAY) + INTERVAL FLOOR(RAND() * 12) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as sale_date,
    FLOOR(1 + RAND() * 5) as store_id,
    FLOOR(1 + RAND() * 50) as product_id,
    CASE WHEN RAND() > 0.3 THEN FLOOR(1 + RAND() * 100) ELSE NULL END as customer_id,
    ((FLOOR(1 + RAND() * 5) - 1) * 3) + FLOOR(1 + RAND() * 3) as salesperson_id,
    FLOOR(1 + RAND() * 6) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.65 THEN FLOOR(RAND() * 20) ELSE 0 END as discount_percentage,
    0 as subtotal,
    0 as tax,
    0 as total,
    ELT(FLOOR(1 + RAND() * 4), 'Cash', 'Card', 'Transfer', 'Credit') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7) t3
LIMIT 700;

UPDATE pos_sales ps
JOIN products p ON ps.product_id = p.product_id
SET 
    ps.unit_price = p.retail_price,
    ps.subtotal = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100), 2),
    ps.tax = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 0.12, 2),
    ps.total = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 1.12, 2)
WHERE ps.sale_date >= '2024-09-01' AND ps.sale_date < '2024-10-01';

-- OCTUBRE 2024 (750 ventas aprox)
INSERT INTO pos_sales (sale_date, store_id, product_id, customer_id, salesperson_id, quantity, unit_price, discount_percentage, subtotal, tax, total, payment_method)
SELECT 
    DATE_ADD('2024-10-01', INTERVAL FLOOR(RAND() * 31) DAY) + INTERVAL FLOOR(RAND() * 12) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as sale_date,
    FLOOR(1 + RAND() * 5) as store_id,
    FLOOR(1 + RAND() * 50) as product_id,
    CASE WHEN RAND() > 0.3 THEN FLOOR(1 + RAND() * 100) ELSE NULL END as customer_id,
    ((FLOOR(1 + RAND() * 5) - 1) * 3) + FLOOR(1 + RAND() * 3) as salesperson_id,
    FLOOR(1 + RAND() * 6) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.6 THEN FLOOR(RAND() * 25) ELSE 0 END as discount_percentage,
    0 as subtotal,
    0 as tax,
    0 as total,
    ELT(FLOOR(1 + RAND() * 4), 'Cash', 'Card', 'Transfer', 'Credit') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8) t3
LIMIT 750;

UPDATE pos_sales ps
JOIN products p ON ps.product_id = p.product_id
SET 
    ps.unit_price = p.retail_price,
    ps.subtotal = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100), 2),
    ps.tax = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 0.12, 2),
    ps.total = ROUND(p.retail_price * ps.quantity * (1 - ps.discount_percentage / 100) * 1.12, 2)
WHERE ps.sale_date >= '2024-10-01' AND ps.sale_date < '2024-11-01';

-- =====================================================
-- CUENTAS POR COBRAR
-- Solo para clientes empresariales (Business)
-- =====================================================
INSERT INTO accounts_receivable (customer_id, invoice_number, invoice_date, due_date, amount, amount_paid, balance, status)
SELECT 
    c.customer_id,
    CONCAT('INV-', LPAD(c.customer_id, 4, '0'), '-', LPAD(FLOOR(1 + RAND() * 999), 3, '0')) as invoice_number,
    DATE_ADD('2024-05-01', INTERVAL FLOOR(RAND() * 180) DAY) as invoice_date,
    DATE_ADD(DATE_ADD('2024-05-01', INTERVAL FLOOR(RAND() * 180) DAY), INTERVAL 30 DAY) as due_date,
    ROUND(5000 + RAND() * 45000, 2) as amount,
    0 as amount_paid,
    0 as balance,
    'Pending' as status
FROM customers c
WHERE c.customer_type = 'Business'
AND RAND() > 0.3;

-- Update amounts paid and balances
UPDATE accounts_receivable
SET 
    amount_paid = CASE 
        WHEN RAND() > 0.7 THEN amount
        WHEN RAND() > 0.4 THEN ROUND(amount * (0.3 + RAND() * 0.6), 2)
        ELSE 0
    END;

UPDATE accounts_receivable
SET 
    balance = amount - amount_paid,
    status = CASE 
        WHEN amount_paid >= amount THEN 'Paid'
        WHEN amount_paid > 0 THEN 'Partial'
        WHEN due_date < CURDATE() THEN 'Overdue'
        ELSE 'Pending'
    END;

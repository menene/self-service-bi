-- =====================================================
-- TECHSTORE WEB DATABASE - DATA SEEDER
-- 6 meses de datos (Mayo 2024 - Octubre 2024)
-- =====================================================

USE techstore_web;

-- =====================================================
-- PRODUCTOS WEB (45 productos - algunos diferentes al POS)
-- =====================================================
INSERT INTO web_products (sku, product_name, category, brand, online_price, is_featured, rating_avg, reviews_count, page_views) VALUES
-- Laptops
('LAP-DELL-001', 'Dell XPS 13 i7 16GB', 'Laptops', 'Dell', 12299.00, TRUE, 4.80, 45, 2850),
('LAP-DELL-002', 'Dell Inspiron 15 i5 8GB', 'Laptops', 'Dell', 7399.00, FALSE, 4.50, 32, 1920),
('LAP-HP-001', 'HP Pavilion 15 i5 8GB', 'Laptops', 'HP', 7899.00, FALSE, 4.40, 28, 1650),
('LAP-HP-002', 'HP Envy 17 i7 16GB', 'Laptops', 'HP', 13799.00, TRUE, 4.70, 21, 1580),
('LAP-MAC-001', 'MacBook Air M2 256GB', 'Laptops', 'Apple', 13799.00, TRUE, 4.90, 87, 5240),
('LAP-MAC-002', 'MacBook Pro M2 512GB', 'Laptops', 'Apple', 21699.00, TRUE, 4.95, 62, 4150),
('LAP-LEN-001', 'Lenovo ThinkPad X1 i7', 'Laptops', 'Lenovo', 12799.00, FALSE, 4.60, 18, 1280),
('LAP-ASUS-001', 'ASUS ROG Strix G15', 'Laptops', 'ASUS', 15699.00, TRUE, 4.85, 39, 3120),
('LAP-ACER-001', 'Acer Aspire 5 i5', 'Laptops', 'Acer', 6399.00, FALSE, 4.30, 41, 2180),
('LAP-MSI-001', 'MSI GF63 Gaming i5', 'Laptops', 'MSI', 9199.00, FALSE, 4.55, 25, 1750),

-- Smartphones
('PHO-IPH-001', 'iPhone 15 Pro 256GB', 'Smartphones', 'Apple', 10799.00, TRUE, 4.85, 124, 7850),
('PHO-IPH-002', 'iPhone 15 128GB', 'Smartphones', 'Apple', 8399.00, TRUE, 4.80, 156, 9340),
('PHO-IPH-003', 'iPhone 14 128GB', 'Smartphones', 'Apple', 7199.00, FALSE, 4.75, 98, 5880),
('PHO-SAM-001', 'Samsung Galaxy S24 Ultra', 'Smartphones', 'Samsung', 9899.00, TRUE, 4.70, 89, 6250),
('PHO-SAM-002', 'Samsung Galaxy S24', 'Smartphones', 'Samsung', 7599.00, TRUE, 4.65, 112, 7420),
('PHO-SAM-003', 'Samsung Galaxy A54', 'Smartphones', 'Samsung', 4199.00, FALSE, 4.50, 145, 8970),
('PHO-XIA-001', 'Xiaomi 13 Pro 512GB', 'Smartphones', 'Xiaomi', 6399.00, FALSE, 4.60, 78, 5120),
('PHO-XIA-002', 'Xiaomi Redmi Note 13', 'Smartphones', 'Xiaomi', 2699.00, TRUE, 4.55, 234, 15840),
('PHO-MOT-001', 'Motorola Edge 40', 'Smartphones', 'Motorola', 4799.00, FALSE, 4.45, 67, 4280),
('PHO-OPP-001', 'OPPO Find X6', 'Smartphones', 'OPPO', 6899.00, FALSE, 4.50, 54, 3780),

-- Accesorios
('ACC-LOG-001', 'Logitech MX Master 3S', 'Accesorios', 'Logitech', 849.00, FALSE, 4.85, 156, 8420),
('ACC-LOG-002', 'Logitech MX Keys', 'Accesorios', 'Logitech', 1149.00, FALSE, 4.80, 98, 5640),
('ACC-APP-001', 'AirPods Pro 2da Gen', 'Accesorios', 'Apple', 2149.00, TRUE, 4.90, 287, 18250),
('ACC-APP-002', 'AirPods 3ra Gen', 'Accesorios', 'Apple', 1649.00, TRUE, 4.75, 198, 12870),
('ACC-SAM-001', 'Samsung Galaxy Buds2 Pro', 'Accesorios', 'Samsung', 1349.00, FALSE, 4.60, 142, 8520),
('ACC-ANK-001', 'Anker PowerCore 20000mAh', 'Accesorios', 'Anker', 429.00, TRUE, 4.70, 321, 19260),
('ACC-BEL-001', 'Belkin USB-C Hub 7 en 1', 'Accesorios', 'Belkin', 529.00, FALSE, 4.55, 89, 5340),
('ACC-RAZ-001', 'Razer DeathAdder V3', 'Accesorios', 'Razer', 629.00, FALSE, 4.75, 124, 7440),
('ACC-COR-001', 'Corsair K70 RGB', 'Accesorios', 'Corsair', 1449.00, FALSE, 4.80, 76, 4560),
('ACC-HYP-001', 'HyperX Cloud II', 'Accesorios', 'HyperX', 849.00, FALSE, 4.65, 112, 6720),

-- Monitores
('MON-LG-001', 'Monitor LG 27" 4K UHD', 'Monitores', 'LG', 3399.00, TRUE, 4.75, 67, 4690),
('MON-LG-002', 'Monitor LG 32" UltraWide', 'Monitores', 'LG', 5199.00, TRUE, 4.85, 42, 3360),
('MON-SAM-001', 'Monitor Samsung 32" Curved', 'Monitores', 'Samsung', 4199.00, FALSE, 4.70, 54, 3780),
('MON-DELL-001', 'Dell UltraSharp 27" 4K', 'Monitores', 'Dell', 4799.00, FALSE, 4.80, 38, 2660),
('MON-ASUS-001', 'ASUS ROG 27" 165Hz', 'Monitores', 'ASUS', 4399.00, TRUE, 4.90, 91, 6370),

-- Tablets
('TAB-APP-001', 'iPad Pro 12.9" 256GB', 'Tablets', 'Apple', 12799.00, TRUE, 4.85, 56, 3920),
('TAB-APP-002', 'iPad Air 10.9" 128GB', 'Tablets', 'Apple', 7199.00, TRUE, 4.75, 78, 5460),
('TAB-SAM-001', 'Samsung Galaxy Tab S9', 'Tablets', 'Samsung', 6399.00, FALSE, 4.65, 43, 3010),
('TAB-SAM-002', 'Samsung Galaxy Tab A8', 'Tablets', 'Samsung', 2699.00, FALSE, 4.50, 89, 6230),

-- Almacenamiento
('STO-SAN-001', 'SanDisk SSD 1TB', 'Almacenamiento', 'SanDisk', 949.00, FALSE, 4.70, 187, 11220),
('STO-WD-001', 'WD My Passport 4TB', 'Almacenamiento', 'Western Digital', 1249.00, FALSE, 4.65, 134, 8040),
('STO-SEA-001', 'Seagate Backup Plus 5TB', 'Almacenamiento', 'Seagate', 1449.00, FALSE, 4.60, 98, 5880),
('STO-SAM-001', 'Samsung T7 SSD 2TB', 'Almacenamiento', 'Samsung', 2149.00, TRUE, 4.80, 76, 5320),
('STO-CRU-001', 'Crucial P5 NVMe 1TB', 'Almacenamiento', 'Crucial', 1149.00, FALSE, 4.75, 112, 6720);

-- =====================================================
-- PROMOCIONES (20 promociones activas/inactivas)
-- =====================================================
INSERT INTO promotions (promo_code, description, discount_type, discount_value, start_date, end_date, usage_limit, times_used, is_active) VALUES
('MAYO10', 'Descuento 10% Mayo', 'Percentage', 10.00, '2024-05-01', '2024-05-31', 500, 387, FALSE),
('VERANO15', 'Verano 15% OFF', 'Percentage', 15.00, '2024-06-01', '2024-06-30', 400, 312, FALSE),
('JULIO2024', 'Especial Julio 12%', 'Percentage', 12.00, '2024-07-01', '2024-07-31', 600, 489, FALSE),
('BACKTOSCHOOL', 'Regreso a Clases 20%', 'Percentage', 20.00, '2024-08-01', '2024-08-31', 800, 674, FALSE),
('SEPT5', 'Septiembre 5% OFF', 'Percentage', 5.00, '2024-09-01', '2024-09-30', 1000, 823, FALSE),
('OCTOBER18', 'Octubre 18% Descuento', 'Percentage', 18.00, '2024-10-01', '2024-10-31', 700, 512, TRUE),
('WELCOME50', 'Bienvenida Q50', 'Fixed', 50.00, '2024-05-01', '2024-12-31', NULL, 1240, TRUE),
('TECH100', 'Tech Q100 OFF', 'Fixed', 100.00, '2024-05-01', '2024-12-31', 2000, 1567, TRUE),
('LAPTOP200', 'Laptops Q200', 'Fixed', 200.00, '2024-06-15', '2024-12-31', 500, 387, TRUE),
('PHONE150', 'Smartphones Q150', 'Fixed', 150.00, '2024-07-01', '2024-12-31', 800, 612, TRUE),
('ESTUDIANTE', 'Estudiantes 15%', 'Percentage', 15.00, '2024-08-01', '2024-12-31', NULL, 892, TRUE),
('EMPRESAS20', 'Empresas 20% OFF', 'Percentage', 20.00, '2024-05-01', '2024-12-31', NULL, 456, TRUE),
('FREESHIP', 'Envío Gratis', 'Fixed', 0.00, '2024-05-01', '2024-12-31', NULL, 3240, TRUE),
('VIP25', 'VIP 25% Descuento', 'Percentage', 25.00, '2024-09-01', '2024-12-31', 300, 198, TRUE),
('FLASH30', 'Flash Sale 30%', 'Percentage', 30.00, '2024-10-15', '2024-10-17', 200, 200, FALSE),
('BUNDLE500', 'Bundle Q500', 'Fixed', 500.00, '2024-06-01', '2024-12-31', 100, 76, TRUE),
('PRIMERA250', 'Primera Compra Q250', 'Fixed', 250.00, '2024-05-01', '2024-12-31', 1500, 1243, TRUE),
('REFERIDO', 'Referido Q75', 'Fixed', 75.00, '2024-05-01', '2024-12-31', NULL, 567, TRUE),
('BLACKFRI40', 'Black Friday Preview 40%', 'Percentage', 40.00, '2024-10-25', '2024-10-31', 150, 89, TRUE),
('CYBER35', 'Cyber Monday 35%', 'Percentage', 35.00, '2024-10-28', '2024-10-31', 250, 134, TRUE);

-- =====================================================
-- CLIENTES WEB (150 clientes)
-- =====================================================
INSERT INTO web_customers (email, full_name, phone, department, city, registration_date, newsletter_subscribed)
SELECT 
    CONCAT('user', FLOOR(1 + RAND() * 99999), '@', 
           ELT(FLOOR(1 + RAND() * 5), 'gmail.com', 'hotmail.com', 'yahoo.com', 'outlook.com', 'icloud.com')) as email,
    CONCAT(
        ELT(FLOOR(1 + RAND() * 20), 'Juan', 'Maria', 'Carlos', 'Ana', 'Luis', 'Sofia', 'Pedro', 'Laura', 
            'Diego', 'Carmen', 'Miguel', 'Elena', 'Jorge', 'Patricia', 'Fernando', 'Isabella', 'Roberto', 'Valentina', 'Ricardo', 'Camila'),
        ' ',
        ELT(FLOOR(1 + RAND() * 20), 'García', 'Rodriguez', 'Martinez', 'Lopez', 'Hernandez', 'Gonzalez', 'Perez', 'Sanchez',
            'Ramirez', 'Torres', 'Flores', 'Rivera', 'Gomez', 'Diaz', 'Cruz', 'Morales', 'Jimenez', 'Reyes', 'Castillo', 'Mendez')
    ) as full_name,
    CONCAT('+502-', FLOOR(3000 + RAND() * 6999), '-', LPAD(FLOOR(RAND() * 9999), 4, '0')) as phone,
    ELT(FLOOR(1 + RAND() * 10), 'Guatemala', 'Sacatepéquez', 'Escuintla', 'Quetzaltenango', 'Alta Verapaz', 
        'Petén', 'Izabal', 'Chimaltenango', 'Sololá', 'Huehuetenango') as department,
    ELT(FLOOR(1 + RAND() * 15), 'Guatemala City', 'Antigua', 'Escuintla', 'Quetzaltenango', 'Cobán', 
        'Flores', 'Puerto Barrios', 'Chimaltenango', 'Panajachel', 'Huehuetenango', 'Mixco', 'Villa Nueva',
        'San Juan Sacatepéquez', 'Amatitlán', 'Villa Canales') as city,
    DATE_ADD('2024-01-01', INTERVAL FLOOR(RAND() * 300) DAY) as registration_date,
    RAND() > 0.4 as newsletter_subscribed
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3) t3
LIMIT 150;

-- =====================================================
-- ÓRDENES WEB
-- Generando aproximadamente 2500-3000 órdenes en 6 meses
-- =====================================================

-- MAYO 2024 (400 órdenes)
INSERT INTO web_orders (order_date, customer_id, product_id, quantity, unit_price, discount_code, discount_amount, shipping_cost, total, order_status, payment_method)
SELECT 
    DATE_ADD('2024-05-01', INTERVAL FLOOR(RAND() * 31) DAY) + INTERVAL FLOOR(RAND() * 24) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as order_date,
    FLOOR(1 + RAND() * 150) as customer_id,
    FLOOR(1 + RAND() * 45) as product_id,
    FLOOR(1 + RAND() * 4) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.65 THEN ELT(FLOOR(1 + RAND() * 5), 'MAYO10', 'WELCOME50', 'TECH100', 'PRIMERA250', 'FREESHIP') ELSE NULL END as discount_code,
    0 as discount_amount,
    CASE WHEN RAND() > 0.3 THEN 50.00 ELSE 0.00 END as shipping_cost,
    0 as total,
    ELT(FLOOR(1 + RAND() * 5), 'Delivered', 'Delivered', 'Delivered', 'Delivered', 'Cancelled') as order_status,
    ELT(FLOOR(1 + RAND() * 3), 'Card', 'Transfer', 'PayPal') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4) t3
LIMIT 400;

-- Update prices and calculate totals for May
UPDATE web_orders wo
JOIN web_products wp ON wo.product_id = wp.product_id
LEFT JOIN promotions p ON wo.discount_code = p.promo_code
SET 
    wo.unit_price = wp.online_price,
    wo.discount_amount = CASE 
        WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
        WHEN p.discount_type = 'Fixed' THEN p.discount_value
        ELSE 0
    END,
    wo.total = ROUND((wp.online_price * wo.quantity) - 
                     CASE 
                         WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
                         WHEN p.discount_type = 'Fixed' THEN p.discount_value
                         ELSE 0
                     END + wo.shipping_cost, 2)
WHERE wo.order_date >= '2024-05-01' AND wo.order_date < '2024-06-01';

-- JUNIO 2024 (450 órdenes)
INSERT INTO web_orders (order_date, customer_id, product_id, quantity, unit_price, discount_code, discount_amount, shipping_cost, total, order_status, payment_method)
SELECT 
    DATE_ADD('2024-06-01', INTERVAL FLOOR(RAND() * 30) DAY) + INTERVAL FLOOR(RAND() * 24) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as order_date,
    FLOOR(1 + RAND() * 150) as customer_id,
    FLOOR(1 + RAND() * 45) as product_id,
    FLOOR(1 + RAND() * 4) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.6 THEN ELT(FLOOR(1 + RAND() * 6), 'VERANO15', 'WELCOME50', 'TECH100', 'LAPTOP200', 'BUNDLE500', 'FREESHIP') ELSE NULL END as discount_code,
    0 as discount_amount,
    CASE WHEN RAND() > 0.3 THEN 50.00 ELSE 0.00 END as shipping_cost,
    0 as total,
    ELT(FLOOR(1 + RAND() * 5), 'Delivered', 'Delivered', 'Delivered', 'Shipped', 'Cancelled') as order_status,
    ELT(FLOOR(1 + RAND() * 3), 'Card', 'Transfer', 'PayPal') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) t3
LIMIT 450;

UPDATE web_orders wo
JOIN web_products wp ON wo.product_id = wp.product_id
LEFT JOIN promotions p ON wo.discount_code = p.promo_code
SET 
    wo.unit_price = wp.online_price,
    wo.discount_amount = CASE 
        WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
        WHEN p.discount_type = 'Fixed' THEN p.discount_value
        ELSE 0
    END,
    wo.total = ROUND((wp.online_price * wo.quantity) - 
                     CASE 
                         WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
                         WHEN p.discount_type = 'Fixed' THEN p.discount_value
                         ELSE 0
                     END + wo.shipping_cost, 2)
WHERE wo.order_date >= '2024-06-01' AND wo.order_date < '2024-07-01';

-- JULIO 2024 (500 órdenes)
INSERT INTO web_orders (order_date, customer_id, product_id, quantity, unit_price, discount_code, discount_amount, shipping_cost, total, order_status, payment_method)
SELECT 
    DATE_ADD('2024-07-01', INTERVAL FLOOR(RAND() * 31) DAY) + INTERVAL FLOOR(RAND() * 24) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as order_date,
    FLOOR(1 + RAND() * 150) as customer_id,
    FLOOR(1 + RAND() * 45) as product_id,
    FLOOR(1 + RAND() * 4) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.6 THEN ELT(FLOOR(1 + RAND() * 6), 'JULIO2024', 'PHONE150', 'TECH100', 'REFERIDO', 'EMPRESAS20', 'FREESHIP') ELSE NULL END as discount_code,
    0 as discount_amount,
    CASE WHEN RAND() > 0.25 THEN 50.00 ELSE 0.00 END as shipping_cost,
    0 as total,
    ELT(FLOOR(1 + RAND() * 5), 'Delivered', 'Delivered', 'Delivered', 'Shipped', 'Processing') as order_status,
    ELT(FLOOR(1 + RAND() * 3), 'Card', 'Transfer', 'PayPal') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) t3
LIMIT 500;

UPDATE web_orders wo
JOIN web_products wp ON wo.product_id = wp.product_id
LEFT JOIN promotions p ON wo.discount_code = p.promo_code
SET 
    wo.unit_price = wp.online_price,
    wo.discount_amount = CASE 
        WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
        WHEN p.discount_type = 'Fixed' THEN p.discount_value
        ELSE 0
    END,
    wo.total = ROUND((wp.online_price * wo.quantity) - 
                     CASE 
                         WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
                         WHEN p.discount_type = 'Fixed' THEN p.discount_value
                         ELSE 0
                     END + wo.shipping_cost, 2)
WHERE wo.order_date >= '2024-07-01' AND wo.order_date < '2024-08-01';

-- AGOSTO 2024 (550 órdenes)
INSERT INTO web_orders (order_date, customer_id, product_id, quantity, unit_price, discount_code, discount_amount, shipping_cost, total, order_status, payment_method)
SELECT 
    DATE_ADD('2024-08-01', INTERVAL FLOOR(RAND() * 31) DAY) + INTERVAL FLOOR(RAND() * 24) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as order_date,
    FLOOR(1 + RAND() * 150) as customer_id,
    FLOOR(1 + RAND() * 45) as product_id,
    FLOOR(1 + RAND() * 5) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.55 THEN ELT(FLOOR(1 + RAND() * 7), 'BACKTOSCHOOL', 'ESTUDIANTE', 'LAPTOP200', 'PHONE150', 'BUNDLE500', 'EMPRESAS20', 'FREESHIP') ELSE NULL END as discount_code,
    0 as discount_amount,
    CASE WHEN RAND() > 0.25 THEN 50.00 ELSE 0.00 END as shipping_cost,
    0 as total,
    ELT(FLOOR(1 + RAND() * 5), 'Delivered', 'Delivered', 'Shipped', 'Processing', 'Pending') as order_status,
    ELT(FLOOR(1 + RAND() * 3), 'Card', 'Transfer', 'PayPal') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6) t3
LIMIT 550;

UPDATE web_orders wo
JOIN web_products wp ON wo.product_id = wp.product_id
LEFT JOIN promotions p ON wo.discount_code = p.promo_code
SET 
    wo.unit_price = wp.online_price,
    wo.discount_amount = CASE 
        WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
        WHEN p.discount_type = 'Fixed' THEN p.discount_value
        ELSE 0
    END,
    wo.total = ROUND((wp.online_price * wo.quantity) - 
                     CASE 
                         WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
                         WHEN p.discount_type = 'Fixed' THEN p.discount_value
                         ELSE 0
                     END + wo.shipping_cost, 2)
WHERE wo.order_date >= '2024-08-01' AND wo.order_date < '2024-09-01';

-- SEPTIEMBRE 2024 (600 órdenes)
INSERT INTO web_orders (order_date, customer_id, product_id, quantity, unit_price, discount_code, discount_amount, shipping_cost, total, order_status, payment_method)
SELECT 
    DATE_ADD('2024-09-01', INTERVAL FLOOR(RAND() * 30) DAY) + INTERVAL FLOOR(RAND() * 24) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as order_date,
    FLOOR(1 + RAND() * 150) as customer_id,
    FLOOR(1 + RAND() * 45) as product_id,
    FLOOR(1 + RAND() * 5) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.55 THEN ELT(FLOOR(1 + RAND() * 7), 'SEPT5', 'VIP25', 'ESTUDIANTE', 'TECH100', 'PHONE150', 'REFERIDO', 'FREESHIP') ELSE NULL END as discount_code,
    0 as discount_amount,
    CASE WHEN RAND() > 0.2 THEN 50.00 ELSE 0.00 END as shipping_cost,
    0 as total,
    ELT(FLOOR(1 + RAND() * 5), 'Delivered', 'Delivered', 'Shipped', 'Processing', 'Pending') as order_status,
    ELT(FLOOR(1 + RAND() * 3), 'Card', 'Transfer', 'PayPal') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6) t3
LIMIT 600;

UPDATE web_orders wo
JOIN web_products wp ON wo.product_id = wp.product_id
LEFT JOIN promotions p ON wo.discount_code = p.promo_code
SET 
    wo.unit_price = wp.online_price,
    wo.discount_amount = CASE 
        WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
        WHEN p.discount_type = 'Fixed' THEN p.discount_value
        ELSE 0
    END,
    wo.total = ROUND((wp.online_price * wo.quantity) - 
                     CASE 
                         WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
                         WHEN p.discount_type = 'Fixed' THEN p.discount_value
                         ELSE 0
                     END + wo.shipping_cost, 2)
WHERE wo.order_date >= '2024-09-01' AND wo.order_date < '2024-10-01';

-- OCTUBRE 2024 (650 órdenes)
INSERT INTO web_orders (order_date, customer_id, product_id, quantity, unit_price, discount_code, discount_amount, shipping_cost, total, order_status, payment_method)
SELECT 
    DATE_ADD('2024-10-01', INTERVAL FLOOR(RAND() * 31) DAY) + INTERVAL FLOOR(RAND() * 24) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as order_date,
    FLOOR(1 + RAND() * 150) as customer_id,
    FLOOR(1 + RAND() * 45) as product_id,
    FLOOR(1 + RAND() * 5) as quantity,
    0 as unit_price,
    CASE WHEN RAND() > 0.5 THEN ELT(FLOOR(1 + RAND() * 8), 'OCTOBER18', 'VIP25', 'BLACKFRI40', 'CYBER35', 'EMPRESAS20', 'TECH100', 'BUNDLE500', 'FREESHIP') ELSE NULL END as discount_code,
    0 as discount_amount,
    CASE WHEN RAND() > 0.2 THEN 50.00 ELSE 0.00 END as shipping_cost,
    0 as total,
    ELT(FLOOR(1 + RAND() * 5), 'Delivered', 'Shipped', 'Processing', 'Pending', 'Pending') as order_status,
    ELT(FLOOR(1 + RAND() * 3), 'Card', 'Transfer', 'PayPal') as payment_method
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7) t3
LIMIT 650;

UPDATE web_orders wo
JOIN web_products wp ON wo.product_id = wp.product_id
LEFT JOIN promotions p ON wo.discount_code = p.promo_code
SET 
    wo.unit_price = wp.online_price,
    wo.discount_amount = CASE 
        WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
        WHEN p.discount_type = 'Fixed' THEN p.discount_value
        ELSE 0
    END,
    wo.total = ROUND((wp.online_price * wo.quantity) - 
                     CASE 
                         WHEN p.discount_type = 'Percentage' THEN ROUND(wp.online_price * wo.quantity * p.discount_value / 100, 2)
                         WHEN p.discount_type = 'Fixed' THEN p.discount_value
                         ELSE 0
                     END + wo.shipping_cost, 2)
WHERE wo.order_date >= '2024-10-01' AND wo.order_date < '2024-11-01';

-- =====================================================
-- SESIONES WEB
-- Generando aproximadamente 15000 sesiones en 6 meses
-- =====================================================

-- Sesiones con conversión (clientes que compraron)
INSERT INTO web_sessions (session_date, customer_id, pages_viewed, session_duration_seconds, device_type, referral_source, converted)
SELECT 
    wo.order_date - INTERVAL FLOOR(RAND() * 3) HOUR as session_date,
    wo.customer_id,
    FLOOR(5 + RAND() * 15) as pages_viewed,
    FLOOR(300 + RAND() * 1800) as session_duration_seconds,
    ELT(FLOOR(1 + RAND() * 3), 'Desktop', 'Mobile', 'Tablet') as device_type,
    ELT(FLOOR(1 + RAND() * 6), 'Google', 'Facebook', 'Instagram', 'Direct', 'Email', 'Other') as referral_source,
    TRUE as converted
FROM web_orders wo
WHERE wo.order_status IN ('Delivered', 'Shipped', 'Processing');

-- Sesiones sin conversión (visitantes que no compraron) - aproximadamente 12000 sesiones
INSERT INTO web_sessions (session_date, customer_id, pages_viewed, session_duration_seconds, device_type, referral_source, converted)
SELECT 
    DATE_ADD('2024-05-01', INTERVAL FLOOR(RAND() * 184) DAY) + INTERVAL FLOOR(RAND() * 24) HOUR + INTERVAL FLOOR(RAND() * 60) MINUTE as session_date,
    CASE WHEN RAND() > 0.4 THEN FLOOR(1 + RAND() * 150) ELSE NULL END as customer_id,
    FLOOR(1 + RAND() * 8) as pages_viewed,
    FLOOR(30 + RAND() * 600) as session_duration_seconds,
    ELT(FLOOR(1 + RAND() * 3), 'Desktop', 'Mobile', 'Tablet') as device_type,
    ELT(FLOOR(1 + RAND() * 6), 'Google', 'Facebook', 'Instagram', 'Direct', 'Email', 'Other') as referral_source,
    FALSE as converted
FROM 
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t3,
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION 
     SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t4,
    (SELECT 1 UNION SELECT 2) t5
LIMIT 12000;

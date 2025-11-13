# 🏪 TechStore - Demo Self-Service BI

**Caso de Estudio**: Sistema de Business Intelligence para cadena de tiendas de tecnología

---

## 📖 Historia del Negocio

**TechStore** es una cadena de retail especializada en productos tecnológicos que opera en Guatemala. La empresa tiene:

- **5 tiendas físicas** en diferentes puntos de la ciudad
- **1 tienda en línea** (e-commerce)
- **Catálogo de 100+ productos** entre laptops, smartphones, accesorios, y más
- **Equipo de ventas** de 15 personas
- **Clientes B2C y B2B** (consumidores finales y empresas)

### 🎯 El Problema

Actualmente TechStore tiene sus datos dispersos en **múltiples sistemas**:

1. **Sistema POS** (Point of Sale - Tiendas Físicas)
   - Registra todas las ventas en tienda
   - Maneja inventario físico
   - Controla cuentas por cobrar de clientes empresariales
   - Base de datos: MariaDB

2. **Sistema Web** (E-commerce)
   - Ventas online
   - Catálogo digital
   - Promociones y descuentos especiales
   - Analytics de comportamiento
   - Base de datos: PostgreSQL

3. **Sistema Contable** (Cuentas por Pagar)
   - Proveedores
   - Órdenes de compra
   - Pagos a proveedores
   - Base de datos: CSV/Excel (legacy)

### 💡 La Solución: Self-Service BI

Se implementará **Metabase** como plataforma de BI para:

✅ **Centralizar** el análisis de datos de múltiples fuentes  
✅ **Democratizar** el acceso a la información  
✅ **Empoderar** a usuarios de negocio (no técnicos)  
✅ **Seguridad**: Solo lectura, sin riesgo de modificar datos  
✅ **Agilidad**: Crear dashboards sin depender de IT  

---

## 🏗️ Arquitectura de Datos

```
┌─────────────────────────┐     ┌─────────────────────────┐
│   POS Database          │     │   Web Database          │
│   (MariaDB)             │     │   (MariaDB)             │
│   techstore_pos         │     │   techstore_web         │
│   Puerto: 3306          │     │   Puerto: 3307          │
└─────────────────────────┘     └─────────────────────────┘
            │                              │
            └──────────────┬───────────────┘
                           │
                           ▼
                  ┌──────────────┐
                  │   METABASE   │
                  │  (Read-Only) │
                  └──────────────┘
                           │
              ┌────────────┼────────────┐
              ▼            ▼            ▼
         Gerente     Analista de    Gerente de
         General       Ventas       E-commerce
```

---

## 💾 Diseño de Base de Datos

**Ver diagramas ER detallados:**
- [Diagrama ER - Base de Datos POS](ER_DIAGRAM_POS.md)
- [Diagrama ER - Base de Datos WEB](ER_DIAGRAM_WEB.md)

**Scripts de inicialización:**
- `pos-init/01-init-pos.sql` - Crea tablas de la base de datos POS
- `web-init/02-init-web.sql` - Crea tablas de la base de datos WEB

### 🔵 Base de Datos 1: POS (Tiendas Físicas)

**Nombre**: `techstore_pos`  
**Motor**: MariaDB 10.11  
**Puerto**: 3306  
**Contenedor**: `pos-database`

**Tablas principales:**
- `suppliers` - Proveedores
- `products` - Catálogo de productos
- `stores` - Sucursales físicas
- `salespersons` - Vendedores
- `customers` - Clientes
- `pos_sales` - Ventas en tienda
- `accounts_receivable` - Cuentas por cobrar

### 🟢 Base de Datos 2: WEB (E-commerce)

**Nombre**: `techstore_web`  
**Motor**: MariaDB 10.11  
**Puerto**: 3307  
**Contenedor**: `web-database`

**Tablas principales:**
- `web_products` - Catálogo online
- `web_customers` - Clientes web
- `promotions` - Códigos de descuento
- `web_orders` - Órdenes de e-commerce
- `web_sessions` - Analytics de navegación

---

## 🎭 Roles y Casos de Uso

### 👔 Gerente General
**Necesita:**
- Dashboard ejecutivo con KPIs principales
- Comparación POS vs Web
- Tendencias de ventas
- Productos más rentables

**Dashboard**: "Executive Summary"
- Total de ventas (ambas fuentes)
- Gráfico de tendencia mensual
- Top 10 productos
- Comparativo por canal (POS vs Web)

### 📊 Analista de Ventas
**Necesita:**
- Análisis detallado por tienda
- Performance de vendedores
- Análisis de inventario
- Cuentas por cobrar

**Dashboards**:
1. "Ventas por Tienda" - Comparar sucursales
2. "Performance de Vendedores" - Rankings y comisiones
3. "Inventario y Reorden" - Productos bajo stock mínimo
4. "Cuentas por Cobrar" - Estado de pagos pendientes

### 🛒 Gerente de E-commerce
**Necesita:**
- Conversión web
- Tráfico y engagement
- Efectividad de promociones
- Comparación con tiendas físicas

**Dashboards**:
1. "Web Analytics" - Sesiones, conversión, tráfico
2. "Productos Online" - Más vistos, mejor rating
3. "Promociones" - ROI de códigos de descuento
4. "Customer Journey" - Desde visita hasta compra

---

## 🚀 Escenarios de Demo

### 📍 Escenario 1: Usuario Sin SQL (No-Code)
**Personaje**: Gerente de Tienda (usuario de negocio)

**Objetivo**: "Quiero ver cuánto vendí esta semana en mi tienda"

**Pasos en Metabase**:
1. New Question → Simple Question
2. Seleccionar tabla: `pos_sales`
3. Filtrar: `store_id` = su tienda
4. Filtrar: `sale_date` últimos 7 días
5. Summarize: Sum of `total`
6. Visualizar como número grande
7. Guardar pregunta
8. Agregar a dashboard

### 📍 Escenario 2: Usuario Con SQL
**Personaje**: Analista de Datos

**Objetivo**: "Comparar rentabilidad por categoría entre POS y Web"

**Query SQL en Metabase**:
```sql
-- Ventas POS
SELECT 
    p.category,
    'POS' as channel,
    SUM(ps.total) as revenue,
    SUM(ps.quantity * (ps.unit_price - p.cost_price)) as profit
FROM pos_sales ps
JOIN products p ON ps.product_id = p.product_id
WHERE ps.sale_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
GROUP BY p.category

UNION ALL

-- Ventas Web (conectar a PostgreSQL)
SELECT 
    wp.category,
    'Web' as channel,
    SUM(wo.total) as revenue,
    SUM(wo.quantity * (wo.unit_price - wp.cost_price)) as profit
FROM web_orders wo
JOIN web_products wp ON wo.product_id = wp.product_id
WHERE wo.order_date >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY wp.category;
```

---

## ⚙️ Instalación y Configuración

### 1. Levantar infraestructura
```bash
docker-compose up -d
```

### 2. Verificar servicios
```bash
docker-compose ps
```

### 3. Acceder a Metabase
- URL: http://localhost:3000
- Completar setup inicial

### 4. Conectar Fuentes de Datos

#### Conexión 1: POS Database
```
Database type: MySQL
Display name: TechStore POS
Host: pos-database
Port: 3306
Database name: techstore_pos
Username: pos_user
Password: pos_password
```

#### Conexión 2: Web Database
```
Database type: MySQL
Display name: TechStore Web
Host: web-database
Port: 3306
Database name: techstore_web
Username: web_user
Password: web_password
```

---

## 📁 Estructura del Proyecto

```
techstore-bi/
├── docker-compose.yml
├── README.md
├── ER_DIAGRAM_POS.md          # Diagrama ER de base POS
├── ER_DIAGRAM_WEB.md          # Diagrama ER de base Web
├── pos-init/
│   ├── 01-init-pos.sql        # Crea tablas de base POS
│   └── 02-seed-pos-data.sql   # Datos de ejemplo POS (6 meses)
└── web-init/
    ├── 01-init-web.sql        # Crea tablas de base Web
    └── 02-seed-web-data.sql   # Datos de ejemplo Web (6 meses)
```

---

## 🎯 Objetivos de la Demo

✅ Demostrar **separación de fuentes** (POS, Web, CSV)  
✅ Mostrar **self-service** para usuarios no técnicos  
✅ Evidenciar **seguridad** (read-only)  
✅ Crear dashboards **sin código** y **con SQL**  
✅ Integrar **múltiples bases de datos**  
✅ Análisis en **tiempo real**  

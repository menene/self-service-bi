# Diagrama ER - Base de Datos WEB (E-commerce)

```
┌─────────────────────────────────────┐
│        WEB_PRODUCTS                 │
├─────────────────────────────────────┤
│ PK  product_id          INT         │
│     sku                 VARCHAR(50) │
│     product_name        VARCHAR(200)│
│     category            VARCHAR(100)│
│     brand               VARCHAR(100)│
│     online_price        DECIMAL     │
│     is_featured         BOOLEAN     │
│     rating_avg          DECIMAL     │
│     reviews_count       INT         │
│     page_views          INT         │
└─────────────────────────────────────┘
              │
              │ 1
              │
              │ N
              ▼
┌─────────────────────────────────────┐
│          WEB_ORDERS                 │
├─────────────────────────────────────┤
│ PK  order_id            INT         │
│     order_date          DATETIME    │
│ FK  customer_id         INT         │
│ FK  product_id          INT         │
│     quantity            INT         │
│     unit_price          DECIMAL     │
│     discount_code       VARCHAR(50) │
│     discount_amount     DECIMAL     │
│     shipping_cost       DECIMAL     │
│     total               DECIMAL     │
│     order_status        ENUM        │
│     payment_method      VARCHAR(50) │
└─────────────────────────────────────┘
              │                              ┌─────────────────────────────┐
              │ N                            │       PROMOTIONS            │
              │                              ├─────────────────────────────┤
              │ 1                            │ PK  promotion_id   INT      │
              ▼                              │     promo_code     VARCHAR  │
┌─────────────────────────────────────┐     │     description    VARCHAR  │
│        WEB_CUSTOMERS                │     │     discount_type  ENUM     │
├─────────────────────────────────────┤     │     discount_value DECIMAL  │
│ PK  customer_id         INT         │     │     start_date     DATE     │
│     email               VARCHAR(200)│     │     end_date       DATE     │
│     full_name           VARCHAR(200)│     │     usage_limit    INT      │
│     phone               VARCHAR(50) │     │     times_used     INT      │
│     department          VARCHAR(100)│     │     is_active      BOOLEAN  │
│     city                VARCHAR(100)│     └─────────────────────────────┘
│     registration_date   DATETIME    │
│     newsletter_subscribed BOOLEAN   │
└─────────────────────────────────────┘
              │
              │ 1
              │
              │ N
              ▼
┌─────────────────────────────────────┐
│        WEB_SESSIONS                 │
├─────────────────────────────────────┤
│ PK  session_id          INT         │
│     session_date        DATETIME    │
│ FK  customer_id         INT (NULL)  │
│     pages_viewed        INT         │
│     session_duration_sec INT        │
│     device_type         VARCHAR(50) │
│     referral_source     VARCHAR(100)│
│     converted           BOOLEAN     │
└─────────────────────────────────────┘
```

## Relaciones:

1. **WEB_PRODUCTS → WEB_ORDERS** (1:N)
   - Un producto puede estar en muchas órdenes

2. **WEB_CUSTOMERS → WEB_ORDERS** (1:N)
   - Un cliente puede hacer muchas órdenes

3. **WEB_CUSTOMERS → WEB_SESSIONS** (1:N)
   - Un cliente puede tener múltiples sesiones de navegación
   - customer_id puede ser NULL para sesiones anónimas

4. **PROMOTIONS** (Independiente)
   - Se relaciona con WEB_ORDERS mediante discount_code (no FK formal)

## Enumeraciones:

**order_status**:
- 'Pending'
- 'Processing'
- 'Shipped'
- 'Delivered'
- 'Cancelled'

**discount_type**:
- 'Percentage'
- 'Fixed'

**device_type**:
- 'Desktop'
- 'Mobile'
- 'Tablet'

**referral_source**:
- 'Google'
- 'Facebook'
- 'Instagram'
- 'Direct'
- 'Email'
- 'Other'

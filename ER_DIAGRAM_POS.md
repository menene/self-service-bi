# Diagrama ER - Base de Datos POS (Tiendas Físicas)

```
┌─────────────────────────────────────┐
│           PRODUCTS                  │
├─────────────────────────────────────┤
│ PK  product_id          INT         │
│     sku                 VARCHAR(50) │
│     product_name        VARCHAR(200)│
│     category            VARCHAR(100)│
│     brand               VARCHAR(100)│
│     cost_price          DECIMAL     │
│     retail_price        DECIMAL     │
│     stock_quantity      INT         │
│     min_stock_level     INT         │
│ FK  supplier_id         INT         │
└─────────────────────────────────────┘
              │
              │ 1
              │
              │ N
              ▼
┌─────────────────────────────────────┐          ┌─────────────────────────────┐
│           POS_SALES                 │          │         STORES              │
├─────────────────────────────────────┤          ├─────────────────────────────┤
│ PK  sale_id             INT         │    ┌────▶│ PK  store_id      INT       │
│     sale_date           DATETIME    │    │     │     store_name    VARCHAR   │
│ FK  store_id            INT         ├────┘     │     zone          VARCHAR   │
│ FK  product_id          INT         │          │     manager_name  VARCHAR   │
│ FK  customer_id         INT         │          │     phone         VARCHAR   │
│ FK  salesperson_id      INT         │          │     opening_date  DATE      │
│     quantity            INT         │          └─────────────────────────────┘
│     unit_price          DECIMAL     │
│     discount_percentage DECIMAL     │          ┌─────────────────────────────┐
│     subtotal            DECIMAL     │          │       SALESPERSONS          │
│     tax                 DECIMAL     │          ├─────────────────────────────┤
│     total               DECIMAL     │    ┌────▶│ PK  salesperson_id INT      │
│     payment_method      VARCHAR(50) │    │     │     full_name      VARCHAR  │
└─────────────────────────────────────┘    │     │ FK  store_id       INT      │
              │                            │     │     hire_date      DATE     │
              │ N                          │     │     commission_rate DECIMAL │
              │                            │     └─────────────────────────────┘
              │ 1                          │
              ▼                            │
┌─────────────────────────────────────┐    │
│          CUSTOMERS                  │    │
├─────────────────────────────────────┤    │
│ PK  customer_id         INT         │◀───┘
│     customer_name       VARCHAR(200)│
│     customer_type       ENUM        │
│     nit                 VARCHAR(20) │
│     email               VARCHAR(200)│
│     phone               VARCHAR(50) │
│     registration_date   DATE        │
│     loyalty_points      INT         │
└─────────────────────────────────────┘
              │
              │ 1
              │
              │ N
              ▼
┌─────────────────────────────────────┐
│      ACCOUNTS_RECEIVABLE            │
├─────────────────────────────────────┤
│ PK  receivable_id       INT         │
│ FK  customer_id         INT         │
│     invoice_number      VARCHAR(50) │
│     invoice_date        DATE        │
│     due_date            DATE        │
│     amount              DECIMAL     │
│     amount_paid         DECIMAL     │
│     balance             DECIMAL     │
│     status              ENUM        │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│          SUPPLIERS                  │
├─────────────────────────────────────┤
│ PK  supplier_id         INT         │
│     company_name        VARCHAR(200)│
│     contact_name        VARCHAR(100)│
│     email               VARCHAR(200)│
│     phone               VARCHAR(50) │
│     country             VARCHAR(100)│
│     payment_terms       INT         │
└─────────────────────────────────────┘
```

## Relaciones:

1. **PRODUCTS → POS_SALES** (1:N)
   - Un producto puede estar en muchas ventas

2. **STORES → POS_SALES** (1:N)
   - Una tienda tiene muchas ventas

3. **CUSTOMERS → POS_SALES** (1:N)
   - Un cliente puede hacer muchas compras

4. **SALESPERSONS → POS_SALES** (1:N)
   - Un vendedor realiza muchas ventas

5. **SALESPERSONS → STORES** (N:1)
   - Cada vendedor pertenece a una tienda

6. **CUSTOMERS → ACCOUNTS_RECEIVABLE** (1:N)
   - Un cliente puede tener múltiples cuentas por cobrar

7. **SUPPLIERS → PRODUCTS** (1:N)
   - Un proveedor suministra varios productos

## Enumeraciones:

**customer_type**:
- 'Individual'
- 'Business'

**receivable_status**:
- 'Pending'
- 'Partial'
- 'Paid'
- 'Overdue'

**payment_method**:
- 'Cash'
- 'Card'
- 'Transfer'
- 'Credit'

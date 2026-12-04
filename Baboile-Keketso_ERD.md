# WITLE ACADEMY CAPSTONE PROJECT: SIZWE COFFEE (PTY) LTD
## Deliverable 01: Entity Relationship Diagram (ERD) & Data Architecture Specification

**Student / Author:** Keketso Ashley Baboile  
**Date:** December 2026  
**Repository Folder:** `01_ERD/`  

---

### 1. Architectural Overview & Schema Design

The Sizwe Coffee relational database is structured as a Star-like Data Warehouse Schema centered around customer order fulfillment and commercial financial ledgering. The architecture separates core entity dimensions (`sizwe_customers`) from transaction line items (`sizwe_sales_lines`), header orders (`sizwe_sales_orders`), credit financial ledgers (`sizwe_ar_ledger`), and commercial investment tables (`sizwe_listing_fees`, `sizwe_trade_promotions`).

---

### 2. Complete Data Dictionary & Entity Catalog

#### Table 1: `sizwe_customers` (Dimension Table)
* **Description**: Master dimension table containing customer metadata, channel classification, credit terms, and operational locations.
* **Primary Key**: `customer_id` (STRING)
* **Columns**:
  * `customer_id` (STRING, PK): Unique customer identifier (e.g., `CUST-001`).
  * `customer_name` (STRING): Legal trading name of retailer or subscriber.
  * `channel` (STRING): Operating channel (`Wholesale` vs. `Subscription`).
  * `credit_limit` (DOUBLE): Maximum allowed credit exposure in ZAR.
  * `payment_terms` (STRING): Contractual payment window (e.g., `Net 30`).

#### Table 2: `sizwe_sales_orders` (Fact Header Table)
* **Description**: Header-level sales transactions tracking order placement, customer assignment, and timestamps.
* **Primary Key**: `order_id` (STRING, PK)
* **Foreign Key**: `customer_id` -> `sizwe_customers.customer_id`
* **Columns**:
  * `order_id` (STRING, PK): Unique sales order identifier.
  * `customer_id` (STRING, FK): Foreign key referencing `sizwe_customers`.
  * `order_date` (DATE): Order transaction date (FY2024 to FY2025).
  * `channel` (STRING): Operating channel (`Wholesale` vs. `Subscription`).

#### Table 3: `sizwe_sales_lines` (Fact Detail Table)
* **Description**: Line-item transaction records containing product SKU details, quantities sold, unit pricing, discounts, and Cost of Goods Sold (COGS).
* **Primary Key**: `line_id` (STRING, PK)
* **Foreign Key**: `order_id` -> `sizwe_sales_orders.order_id`
* **Columns**:
  * `line_id` (STRING, PK): Unique transaction line identifier.
  * `order_id` (STRING, FK): Foreign key referencing `sizwe_sales_orders`.
  * `sku` (STRING): Stock Keeping Unit product code (23 distinct SKUs).
  * `units` (INT): Quantity of units sold.
  * `list_price` (DOUBLE): Standard list price per unit in ZAR.
  * `discount_rate` (DOUBLE): Discount percentage applied to line item.
  * `unit_cogs` (DOUBLE): Manufacturing and procurement cost per unit.
  * `line_revenue` (DOUBLE): Realized gross revenue (`units * list_price * (1 - discount_rate)`).
  * `line_cogs` (DOUBLE): Total cost of goods sold (`units * unit_cogs`).

#### Table 4: `sizwe_ar_ledger` (Financial Ledger Table)
* **Description**: Accounts Receivable tracking ledger recording invoiced revenue, cash collections, open balances, and payment status.
* **Primary Key**: `ar_id` (STRING, PK)
* **Foreign Key**: `customer_id` -> `sizwe_customers.customer_id`
* **Columns**:
  * `ar_id` (STRING, PK): Unique AR record identifier.
  * `customer_id` (STRING, FK): Foreign key referencing `sizwe_customers`.
  * `invoice_amount` (DOUBLE): Invoiced sales revenue in ZAR.
  * `amount_collected` (DOUBLE): Cash collected to date.
  * `open_balance` (DOUBLE): Uncollected receivable balance (`invoice_amount - amount_collected`).
  * `dso_days` (DOUBLE): Days Sales Outstanding for invoice collection.

#### Table 5: `sizwe_listing_fees` (Commercial Expense Table)
* **Description**: Supermarket slotting and listing fees incurred to secure retail shelf placement.
* **Primary Key**: `fee_id` (STRING, PK)
* **Foreign Key**: `customer_id` -> `sizwe_customers.customer_id`
* **Columns**:
  * `fee_id` (STRING, PK): Unique fee transaction identifier.
  * `customer_id` (STRING, FK): Wholesale supermarket customer identifier.
  * `fee_amount` (DOUBLE): Supermarket slotting fee spend in ZAR (Total: R7 207 500,00).

#### Table 6: `sizwe_trade_promotions` (Commercial Expense Table)
* **Description**: Retail trade promotional allowances, co-op advertising, and price promotion spend.
* **Primary Key**: `promo_id` (STRING, PK)
* **Foreign Key**: `customer_id` -> `sizwe_customers.customer_id`
* **Columns**:
  * `promo_id` (STRING, PK): Unique promotional transaction identifier.
  * `customer_id` (STRING, FK): Wholesale customer identifier.
  * `promo_amount` (DOUBLE): Trade promotion spend in ZAR (Total: R5 733 763,43).

---

### 3. Entity Relationships & Cardinality Specification

1. **`sizwe_customers` to `sizwe_sales_orders`**: One-to-Many (`1 : N`). One customer can place multiple sales orders.
2. **`sizwe_sales_orders` to `sizwe_sales_lines`**: One-to-Many (`1 : N`). One sales order contains multiple line items.
3. **`sizwe_customers` to `sizwe_ar_ledger`**: One-to-Many (`1 : N`). One customer has multiple AR ledger records.
4. **`sizwe_customers` to `sizwe_listing_fees`**: One-to-Many (`1 : N`). 100% concentrated in Wholesale channel.
5. **`sizwe_customers` to `sizwe_trade_promotions`**: One-to-Many (`1 : N`). 100% concentrated in Wholesale channel.

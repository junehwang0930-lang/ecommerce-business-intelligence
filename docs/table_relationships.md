# Table Relationships

## 1. Overview

This document defines the proposed relationships between the
nine tables in the Olist Brazilian E-Commerce Dataset.

Relationships are based on primary key validation, foreign key
validation, and the observed grain of each dataset.

## 2. Primary Keys

| Table | Primary Key |
|---|---|
| orders | order_id |
| customers | customer_id |
| order_items | (order_id, order_item_id) |
| products | product_id |
| category_translation | product_category_name |
| sellers | seller_id |
| payments | (order_id, payment_sequential) |
| reviews | (review_id, order_id) |
| geolocation | None in raw dataset |

## 3. Table Relationships

| Parent Table | Child Table | Join Key | Cardinality |
|---|---|---|---|
| customers | orders | customer_id | One-to-One |
| orders | order_items | order_id | One-to-Many |
| orders | payments | order_id | One-to-Many |
| orders | reviews | order_id | One-to-Many |
| products | order_items | product_id | One-to-Many |
| sellers | order_items | seller_id | One-to-Many |
| category_translation | products | product_category_name | One-to-Many (proposed) |

Some parent records have no matching child records.
Therefore, these relationships do not imply that every parent
record must have a corresponding child record.

## 4. Foreign Key Validation

| Child Table | Foreign Key | Referenced Table | Matched | Unmatched |
|---|---|---|---:|---:|
| orders | customer_id | customers | 99,441 | 0 |
| order_items | order_id | orders | 112,650 | 0 |
| order_items | product_id | products | 112,650 | 0 |
| order_items | seller_id | sellers | 112,650 | 0 |
| payments | order_id | orders | 103,886 | 0 |
| reviews | order_id | orders | 99,224 | 0 |
| products | product_category_name | category_translation | 32,328 | 13 |

The category translation validation excludes 610 products
with missing category names.

## 5. Parent Records Without Child Records

| Parent Table | Child Table | Unmatched Parent Records |
|---|---|---:|
| orders | order_items | 775 |
| orders | payments | 1 |
| orders | reviews | 768 |

These records do not necessarily violate foreign key integrity.
They indicate that some parent records have no corresponding
child records.

## 6. Geolocation Relationships

The raw Geolocation table does not contain a unique
ZIP code prefix key.

Joining it directly to Customers or Sellers may produce
unintended row multiplication.

A cleaned lookup table will be considered during data
transformation, with one representative record per ZIP code prefix.

Proposed relationships after transformation:

| Parent Table | Child Table | Cardinality |
|---|---|---|
| Cleaned Geolocation | Customers | One-to-Many |
| Cleaned Geolocation | Sellers | One-to-Many |

Unmatched ZIP code prefixes must be handled before enforcing
foreign key constraints.

## 7. Analytical Considerations

- Orders represents the order-level grain.
- Order Items represents the item-level grain.
- Payments represents the payment-record-level grain.
- Reviews represents the review-order-association-level grain.
- Customer retention analysis should use customer_unique_id.
- Joining multiple transactional tables directly may inflate
  revenue, payment totals, or review counts.
- Aggregation should be performed at the appropriate grain
  before combining tables when necessary.

## 8. Conclusion

The proposed data model provides the foundation for relational
database design and business intelligence analysis.

Final primary keys, foreign keys, and database constraints
will be established after data cleaning and transformation.
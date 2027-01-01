# Data Dictionary

## 1. Orders

**Source:** `olist_orders_dataset.csv`

**Description:** Contains order identifiers, order statuses,
and timestamps associated with the order lifecycle.

**Dimensions:** 99,441 rows × 8 columns

**Grain:** One row per order.

| Column | Data Type | Key | Nullable | Description |
|---|---|---|---|---|
| order_id | String | PK | No | Unique order identifier |
| customer_id | String | FK | No | Customer identifier associated with the order |
| order_status | String | — | No | Status of the order |
| order_purchase_timestamp | String | — | No | Timestamp of order placement |
| order_approved_at | String | — | Yes | Timestamp of payment approval |
| order_delivered_carrier_date | String | — | Yes | Timestamp of order handover to the carrier |
| order_delivered_customer_date | String | — | Yes | Timestamp of delivery to the customer |
| order_estimated_delivery_date | String | — | No | Estimated delivery date |

## 2. Customers

**Source:** `olist_customers_dataset.csv`

**Description:** Contains customer identifiers and geographic information.

**Dimensions:** 99,441 rows × 5 columns

**Grain:** One row per order-specific customer identifier.

| Column | Data Type | Key | Nullable | Description |
|---|---|---|---|---|
| customer_id | String | PK | No | Unique customer identifier associated with an order |
| customer_unique_id | String | — | No | Identifier used to recognize repeat customers |
| customer_zip_code_prefix | Integer | — | No | First five digits of the customer's ZIP code |
| customer_city | String | — | No | Customer's city |
| customer_state | String | — | No | Customer's state |

## 3. Order Items

**Source:** `olist_order_items_dataset.csv`

**Description:** Contains individual items purchased within each order,
including product, seller, pricing, and shipping information.

**Dimensions:** 112,650 rows x 7 columns

**Grain:** One row per order item.

**Composite Primary Key:** (order_id, order_item_id)

| Column | Data Type | Key | Nullable | Description |
|---|---|---|---|---|
| order_id | String | Composite PK, FK | No | Identifier of the associated order |
| order_item_id | Integer | Composite PK | No | Sequential item number within an order |
| product_id | String | FK | No | Identifier of the purchased product |
| seller_id | String | FK | No | Identifier of the seller |
| shipping_limit_date | String | - | No | Deadline for the seller to hand over the item for shipping |
| price | Float | - | No | Price of the item in Brazilian reais (BRL) |
| freight_value | Float | - | No | Shipping cost associated with the item in BRL |

## 4. Products

**Source:** `olist_products_dataset.csv`

**Description:** Contains product identifiers, categories,
metadata, and physical characteristics.

**Dimensions:** 32,951 rows x 9 columns

**Grain:** One row per product.

| Column | Data Type | Key | Nullable | Description |
|---|---|---|---|---|
| product_id | String | PK | No | Unique product identifier |
| product_category_name | String | Candidate FK | Yes | Product category name in Portuguese |
| product_name_lenght | Float | - | Yes | Number of characters in the product name |
| product_description_lenght | Float | - | Yes | Number of characters in the product description |
| product_photos_qty | Float | - | Yes | Number of product photos |
| product_weight_g | Float | - | Yes | Product weight in grams |
| product_length_cm | Float | - | Yes | Product length in centimeters |
| product_height_cm | Float | - | Yes | Product height in centimeters |
| product_width_cm | Float | - | Yes | Product width in centimeters |

**Note:** Original column names are preserved, including
the spelling errors in "lenght".

## 5. Product Category Translation

**Source:** `product_category_name_translation.csv`

**Description:** Provides English translations of Portuguese
product category names.

**Dimensions:** 71 rows x 2 columns

**Grain:** One row per translated product category.

| Column | Data Type | Key | Nullable | Description |
|---|---|---|---|---|
| product_category_name | String | PK | No | Product category name in Portuguese |
| product_category_name_english | String | - | No | English translation of the product category name |

## 6. Sellers

**Source:** `olist_sellers_dataset.csv`

**Description:** Contains seller identifiers and geographic
information.

**Dimensions:** 3,095 rows x 4 columns

**Grain:** One row per seller.

| Column | Data Type | Key | Nullable | Description |
|---|---|---|---|---|
| seller_id | String | PK | No | Unique seller identifier |
| seller_zip_code_prefix | Integer | - | No | First five digits of the seller's ZIP code |
| seller_city | String | - | No | Seller's city |
| seller_state | String | - | No | Seller's state |

## 7. Order Payments

**Source:** `olist_order_payments_dataset.csv`

**Description:** Contains payment records, payment methods,
installment information, and payment amounts.

**Dimensions:** 103,886 rows x 5 columns

**Grain:** One row per payment record.

**Composite Primary Key:** (order_id, payment_sequential)

| Column | Data Type | Key | Nullable | Description |
|---|---|---|---|---|
| order_id | String | Composite PK, FK | No | Identifier of the associated order |
| payment_sequential | Integer | Composite PK | No | Sequential payment record number within an order |
| payment_type | String | - | No | Payment method used for the transaction |
| payment_installments | Integer | - | No | Number of payment installments |
| payment_value | Float | - | No | Payment amount in BRL |

## 8. Order Reviews

**Source:** `olist_order_reviews_dataset.csv`

**Description:** Contains customer review scores, optional
written feedback, and review-related timestamps.

**Dimensions:** 99,224 rows x 7 columns

**Grain:** One row per review-order association.

**Composite Primary Key:** (review_id, order_id)

| Column | Data Type | Key | Nullable | Description |
|---|---|---|---|---|
| review_id | String | Composite PK | No | Review identifier |
| order_id | String | Composite PK, FK | No | Identifier of the reviewed order |
| review_score | Integer | - | No | Customer satisfaction score from 1 to 5 |
| review_comment_title | String | - | Yes | Optional title of the customer review |
| review_comment_message | String | - | Yes | Optional written customer feedback |
| review_creation_date | String | - | No | Date the review request was created |
| review_answer_timestamp | String | - | No | Timestamp of the customer's review response |

## 9. Geolocation

**Source:** `olist_geolocation_dataset.csv`

**Description:** Contains Brazilian ZIP code prefixes,
geographic coordinates, cities, and states.

**Dimensions:** 1,000,163 rows x 5 columns

**Grain:** One row per recorded geolocation observation.

**Primary Key:** None in the raw dataset.

| Column | Data Type | Key | Nullable | Description |
|---|---|---|---|---|
| geolocation_zip_code_prefix | Integer | - | No | First five digits of the ZIP code |
| geolocation_lat | Float | - | No | Geographic latitude in decimal degrees |
| geolocation_lng | Float | - | No | Geographic longitude in decimal degrees |
| geolocation_city | String | - | No | City associated with the geographic record |
| geolocation_state | String | - | No | State associated with the geographic record |

---

## Documentation Notes

- Data types represent the raw dataset as loaded into pandas.
- Nullable indicates whether missing values were observed.
- Primary and foreign keys represent proposed database keys
  based on data profiling, not enforced database constraints.
- Candidate foreign keys require additional validation or cleaning.
- ZIP code prefixes should be converted to strings to preserve
  leading zeros.
- Date and timestamp columns should be converted to appropriate
  datetime types during data transformation.
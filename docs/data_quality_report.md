# Data Quality Report

## 1. Overview

This report documents the initial data quality assessment of the Olist
Brazilian E-Commerce Dataset.

The objective is to identify data quality issues, validate table
relationships, and establish cleaning strategies before database
integration and business analysis.

## 2. Validation Methods

The following data profiling and validation methods were used:

- Dataset structure and dimensions
- Data type inspection
- Missing value detection
- Missing value rate calculation
- Primary key validation
- Composite primary key validation
- Foreign key validation
- Duplicate detection
- Descriptive statistics
- Numerical outlier detection
- Geographic coordinate validation

## 3. Dataset Summary

| Dataset | Rows | Columns | Proposed Primary Key |
|---|---:|---:|---|
| Orders | 99,441 | 8 | order_id |
| Customers | 99,441 | 5 | customer_id |
| Order Items | 112,650 | 7 | (order_id, order_item_id) |
| Products | 32,951 | 9 | product_id |
| Category Translation | 71 | 2 | product_category_name |
| Sellers | 3,095 | 4 | seller_id |
| Payments | 103,886 | 5 | (order_id, payment_sequential) |
| Reviews | 99,224 | 7 | (review_id, order_id) |
| Geolocation | 1,000,163 | 5 | None in raw dataset |

---

## 4. Orders

### Findings

- No duplicate order identifiers were found.
- No missing primary key values were found.
- All customer identifiers matched the Customers table.
- Order timestamp columns were loaded as strings.

### Missing Values

| Column | Missing Count |
|---|---:|
| order_approved_at | 160 |
| order_delivered_carrier_date | 1,783 |
| order_delivered_customer_date | 2,965 |

Most missing delivery timestamps were associated with orders
that were not marked as delivered.

However, several delivered orders contained missing timestamps.

| Column | Missing Among Delivered Orders |
|---|---:|
| order_approved_at | 14 |
| order_delivered_carrier_date | 2 |
| order_delivered_customer_date | 8 |

### Proposed Cleaning Strategy

- Convert timestamp columns to datetime data types.
- Preserve incomplete and canceled order records.
- Retain missing timestamps rather than inventing values.
- Flag delivered orders with missing delivery-related timestamps.
- Exclude records with insufficient timestamps from calculations
  that require those values.

---

## 5. Customers

### Findings

- Total customer records: 99,441.
- Unique customer_unique_id values: 96,096.
- Repeated customer_unique_id occurrences beyond the first: 3,345.
- No missing values were found.
- Customer identifiers matched the Orders table.
- 278 customer records had ZIP code prefixes that did not match
  the Geolocation table.

Repeated customer_unique_id values do not necessarily represent
duplicate records. They allow customers to be identified across
multiple orders.

### Proposed Cleaning Strategy

- Preserve repeated customer_unique_id values.
- Use customer_unique_id for customer retention and repeat
  purchase analysis.
- Convert ZIP code prefixes to strings to preserve leading zeros.
- Preserve customers with unmatched geolocation records.

---

## 6. Order Items

### Findings

- Total order item records: 112,650.
- Repeated order_id occurrences beyond the first: 13,984.
- No duplicate composite key combinations were found.
- No missing values were found.
- All order_id values matched the Orders table.
- All product_id values matched the Products table.
- All seller_id values matched the Sellers table.

### Orders Without Item Records

A total of 775 orders had no corresponding order item records.

| Order Status | Count |
|---|---:|
| unavailable | 603 |
| canceled | 164 |
| created | 5 |
| invoiced | 2 |
| shipped | 1 |
| Total | 775 |

The majority of these orders were unavailable or canceled.
The invoiced and shipped records require additional attention.

### Proposed Cleaning Strategy

- Use (order_id, order_item_id) as the composite primary key.
- Preserve repeated order_id values.
- Convert shipping_limit_date to a datetime data type.
- Validate price and freight_value for invalid numerical values.
- Preserve orders without items in the Orders table.
- Account for missing item records during revenue analysis.

---

## 7. Products

### Findings

- Total products: 32,951.
- No duplicate product identifiers were found.
- No missing primary key values were found.
- All product identifiers in Order Items matched this table.

### Missing Values

| Column | Missing Count | Missing Rate |
|---|---:|---:|
| product_category_name | 610 | 1.85% |
| product_name_lenght | 610 | 1.85% |
| product_description_lenght | 610 | 1.85% |
| product_photos_qty | 610 | 1.85% |
| product_weight_g | 2 | 0.01% |
| product_length_cm | 2 | 0.01% |
| product_height_cm | 2 | 0.01% |
| product_width_cm | 2 | 0.01% |

The 610 products with missing category names also had missing
product name lengths, description lengths, and photo quantities.

### Proposed Cleaning Strategy

- Preserve products with missing metadata.
- Use an Unknown category label for reporting where appropriate.
- Retain missing physical measurements when reliable replacement
  values are unavailable.
- Correct the spelling of product_name_lenght and
  product_description_lenght.
- Review numerical columns for invalid values.

---

## 8. Product Category Translation

### Findings

- Total translation records: 71.
- No missing values were found.
- No duplicate Portuguese category names were found.
- No duplicate English category names were found.

Among products with non-missing category names:

- 32,328 product records matched the translation table.
- 13 product records did not match the translation table.

### Unmatched Categories

| Portuguese Category | Product Count | Proposed English Translation |
|---|---:|---|
| portateis_cozinha_e_preparadores_de_alimentos | 10 | portable_kitchen_and_food_preparation_appliances |
| pc_gamer | 3 | gaming_pc |

### Proposed Cleaning Strategy

- Review and add the two missing category translations.
- Preserve the original Portuguese category names.
- Revalidate category relationships after cleaning.
- Handle missing product categories separately.

---

## 9. Sellers

### Findings

- Total sellers: 3,095.
- No duplicate seller identifiers were found.
- No missing values were found.
- All seller identifiers in Order Items matched this table.
- All sellers appeared in the Order Items table.
- Seven seller records had ZIP code prefixes that did not match
  the Geolocation table.

### Proposed Cleaning Strategy

- Preserve all seller records.
- Convert ZIP code prefixes to strings.
- Retain unmatched sellers with their existing city and state
  information.

---

## 10. Order Payments

### Findings

- Total payment records: 103,886.
- Repeated order_id occurrences beyond the first: 4,446.
- No duplicate composite key combinations were found.
- No missing values were found.
- All payment records matched existing orders.
- One delivered order had no corresponding payment record.

### Numerical Validation

No negative payment values were observed.

However, the following records require attention:

| Issue | Record Count |
|---|---:|
| Zero payment value | 9 |
| Zero payment installments | 2 |
| Orders without payment records | 1 |

### Zero Payment Investigation

The nine zero-value payment records belonged to eight unique orders.

- Six zero-value voucher records were associated with orders
  containing additional positive payment records.
- Three zero-value records used the not_defined payment type
  and were associated with canceled orders.

A zero-value payment record does not necessarily indicate that
the total payment amount of an order is zero.

### Proposed Cleaning Strategy

- Use (order_id, payment_sequential) as the composite primary key.
- Preserve valid multiple-payment records.
- Retain zero-value records for transparency.
- Flag zero-installment credit card records for further review.
- Do not assume that missing payment records represent zero revenue.
- Aggregate payment values at the order level when calculating
  order-level payment totals.

---

## 11. Order Reviews

### Findings

- Total review records: 99,224.
- Repeated review_id occurrences beyond the first: 814.
- Repeated order_id occurrences beyond the first: 551.
- No duplicate composite key combinations were found.
- All review records matched existing orders.
- A total of 768 orders had no corresponding review records.
- All review scores were between 1 and 5.

### Missing Values

| Column | Missing Count |
|---|---:|
| review_comment_title | 87,656 |
| review_comment_message | 58,247 |

Written review comments are optional and their absence does not
necessarily indicate invalid review records.

Inspection of repeated review identifiers revealed examples of
matching review content associated with different order identifiers.

### Proposed Cleaning Strategy

- Use (review_id, order_id) as the composite primary key.
- Preserve review-order associations.
- Retain reviews without written comments.
- Convert review timestamp columns to datetime data types.
- Define the appropriate review grain before calculating
  customer satisfaction metrics.
- Avoid unintentional double counting during table joins.

---

## 12. Geolocation

### Findings

- Total records: 1,000,163.
- Unique ZIP code prefixes: 19,015.
- Repeated ZIP prefix occurrences beyond the first: 981,148.
- Exact duplicate rows beyond the first: 261,831.
- No missing values were found.
- ZIP code prefixes were not unique.

Multiple geographic observations may legitimately share the
same ZIP code prefix. However, exact duplicate rows require
separate consideration.

### Geographic Coordinate Validation

The following approximate bounding box was used to screen
coordinates associated with Brazil:

| Coordinate | Lower Bound | Upper Bound |
|---|---:|---:|
| Latitude | -34 | 6 |
| Longitude | -74 | -28 |

A total of 31 records fell outside these boundaries.

This bounding box is an approximate screening method and does
not represent an exact national boundary.

### ZIP Code Coverage

| Related Table | Matched Records | Unmatched Records |
|---|---:|---:|
| Customers | 99,163 | 278 |
| Sellers | 3,088 | 7 |

### Proposed Cleaning Strategy

- Investigate and remove unnecessary exact duplicate rows.
- Exclude confirmed invalid geographic coordinates from
  coordinate-based calculations.
- Convert ZIP code prefixes to strings.
- Investigate inconsistent city names and state assignments.
- Create a representative geolocation lookup table with one
  row per ZIP code prefix.
- Revalidate ZIP code coverage after transformation.
- Preserve unmatched customer and seller records.

---

## 13. Data Quality Priorities

| Priority | Issue | Proposed Action |
|---|---|---|
| High | Geolocation exact duplicates | Deduplicate geographic observations |
| High | Invalid geographic coordinates | Investigate and exclude invalid coordinates |
| High | Timestamp data types | Convert strings to datetime |
| High | Potential join duplication | Respect table grain and composite keys |
| Medium | Missing category translations | Complete the translation lookup |
| Medium | Missing delivery timestamps | Flag incomplete records |
| Medium | Missing payment records | Preserve and investigate |
| Medium | Unmatched ZIP codes | Retain unmatched records and report coverage |
| Low | Optional missing review comments | Preserve missing values |
| Low | Product column spelling errors | Standardize column names |

---

## 14. Limitations

- The dataset contains historical e-commerce transactions and
  may not represent current market conditions.
- Some missing values cannot be reliably reconstructed.
- The underlying causes of certain data anomalies cannot be
  confirmed from the available datasets alone.
- The geographic bounding box provides approximate validation.
- Foreign key coverage does not guarantee complete business
  consistency across related records.
- Additional validation will be performed during the data
  cleaning and transformation phase.

## 15. Conclusion

Initial data profiling identified several data quality issues,
including missing timestamps, incomplete category translations,
geographic anomalies, and repeated identifiers.

Most core table relationships demonstrated strong referential
coverage. Repeated identifiers were often consistent with
the expected grain of transactional tables.

The findings documented in this report will guide the next
phase of data cleaning, transformation, and relational
database design.
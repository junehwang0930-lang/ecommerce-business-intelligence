
# Data Cleaning and Transformation Report

## 1. Overview

This report documents the data cleaning, transformation, and validation
process performed on the Olist Brazilian E-Commerce Dataset.

The primary objective was to prepare reliable, consistent, and
analysis-ready data for PostgreSQL integration, business analytics,
statistical analysis, and Power BI dashboard development.

The cleaning process emphasizes data integrity, reproducibility,
and the preservation of meaningful business information.

## 2. Tools and Environment

- Python
- pandas
- Jupyter Notebook
- Visual Studio Code
- Git and GitHub

Cleaning notebook: `notebooks/02_data_cleaning.ipynb`

Raw datasets: `data/raw/`

Processed datasets: `data/processed/`

## 3. Dataset Summary

| Dataset | Original Rows | Cleaned Rows | Cleaned Columns |
|---|---:|---:|---:|
| Orders | 99,441 | 99,441 | 11 |
| Customers | 99,441 | 99,441 | 5 |
| Order Items | 112,650 | 112,650 | 7 |
| Products | 32,951 | 32,951 | 9 |
| Category Translation | 71 | 74 | 2 |
| Sellers | 3,095 | 3,095 | 4 |
| Payments | 103,886 | 103,886 | 5 |
| Reviews | 99,224 | 99,224 | 7 |
| Geolocation | 1,000,163 | 19,003 | 3 |

The reduction in geolocation records reflects duplicate removal,
coordinate filtering, and aggregation into a ZIP-code-level lookup
table rather than the loss of transactional records.

---

## 4. Orders

### Cleaning Actions

- Converted five timestamp columns to datetime data types.
- Preserved incomplete and canceled orders.
- Retained missing timestamps without artificial imputation.
- Validated the chronological consistency of order events.
- Created three Boolean data quality flags.

### Missing Values

| Column | Missing Count |
|---|---:|
| order_approved_at | 160 |
| order_delivered_carrier_date | 1,783 |
| order_delivered_customer_date | 2,965 |

### Data Quality Flags

| Flag | Description | Flagged Rows |
|---|---|---:|
| invalid_carrier_sequence | Carrier delivery occurred before order approval | 1,359 |
| invalid_delivery_sequence | Customer delivery occurred before carrier delivery | 23 |
| missing_delivered_date | Delivered order has no customer delivery timestamp | 8 |

A total of 1,390 distinct order records were flagged.

Additional chronological checks were performed to identify carrier
events before purchase and customer deliveries before approval.
These checks did not identify additional unflagged records.

### Decision and Rationale

Flagged records were retained because timestamp inconsistencies do
not necessarily invalidate other information associated with an order.

These flags allow problematic records to be excluded selectively
from delivery-related analyses while preserving them for other
appropriate business analyses.

A False flag does not guarantee that all timestamps are available.

### Final Output

`orders_cleaned.csv`

---

## 5. Customers

### Cleaning Actions

- Converted ZIP code prefixes to strings.
- Standardized ZIP code prefixes to five characters.
- Verified that city names contained no leading or trailing whitespace.
- Verified lowercase city and uppercase state formatting.
- Preserved repeated customer_unique_id values.
- Validated geolocation lookup coverage.

### Validation Results

| Metric | Value |
|---|---:|
| Total Customer Records | 99,441 |
| Unique Customer Identifiers | 96,096 |
| Missing Values | 0 |
| State-Level Codes | 27 |
| Matched Geolocation Records | 99,088 |
| Unmatched Geolocation Records | 353 |
| Geolocation Match Rate | 99.65% |

### Decision and Rationale

Repeated customer_unique_id values were preserved because they
represent customers associated with multiple orders.

These identifiers are essential for customer retention and repeat
purchase analyses.

Customers without matching coordinates were also retained because
missing geographical information does not invalidate their
transactional information.

### Final Output

`customers_cleaned.csv`

---

## 6. Order Items

### Cleaning Actions

- Converted shipping_limit_date to a datetime data type.
- Validated the composite key structure.
- Checked for missing values.
- Examined numerical distributions.
- Identified statistical outliers using the interquartile range method.
- Investigated the highest-priced product using the Products dataset.

### Numerical Validation

| Column | Minimum | Maximum | IQR Outliers |
|---|---:|---:|---:|
| price | 0.85 | 6,735.00 | 8,427 |
| freight_value | 0.00 | 409.68 | 12,134 |

No missing values were identified.

The IQR method used the following thresholds:

- Lower Fence = Q1 - 1.5 × IQR
- Upper Fence = Q3 + 1.5 × IQR

### Decision and Rationale

Statistical outliers were retained because unusually high prices
and shipping costs may represent legitimate transactions.

The highest-priced item was associated with a household utilities
product weighing 30 kilograms.

Although this does not establish the correctness of its price,
the available information did not provide sufficient evidence
to classify the record as erroneous.

Removing legitimate high-value transactions could underestimate
revenue and distort business performance metrics.

### Final Output

`order_items_cleaned.csv`

---

## 7. Products

### Cleaning Actions

- Corrected misspelled column names.
- Replaced missing category names with "unknown".
- Converted four zero-weight records to missing values.
- Converted product metadata counts to nullable integer data types.
- Preserved missing numerical attributes without arbitrary imputation.

### Column Name Corrections

| Original Column | Corrected Column |
|---|---|
| product_name_lenght | product_name_length |
| product_description_lenght | product_description_length |

### Remaining Missing Values

| Column | Missing Count |
|---|---:|
| product_category_name | 0 |
| product_name_length | 610 |
| product_description_length | 610 |
| product_photos_qty | 610 |
| product_weight_g | 6 |
| product_length_cm | 2 |
| product_height_cm | 2 |
| product_width_cm | 2 |

### Zero-Weight Treatment

Four products in the cama_mesa_banho category had recorded
weights of zero despite having nonzero physical dimensions.

These values were treated as unknown rather than realistic
product weights.

The missing weight count therefore increased from two to six.

### Decision and Rationale

Missing product information was preserved to avoid introducing
unsupported estimates.

Products with missing categories were assigned to an explicit
"unknown" category so their associated sales could remain
included in category-level reporting.

### Final Output

`products_cleaned.csv`

---

## 8. Category Translation

### Cleaning Actions

- Compared product categories against the translation table.
- Identified missing category mappings.
- Added three English category mappings.
- Validated category key uniqueness.
- Verified that all product categories had corresponding mappings.

### Added Category Mappings

| Portuguese Category | English Category | Products |
|---|---|---:|
| pc_gamer | gaming_pc | 3 |
| portateis_cozinha_e_preparadores_de_alimentos | portable_kitchen_and_food_preparation_appliances | 10 |
| unknown | unknown | 610 |

### Validation Results

| Metric | Before | After |
|---|---:|---:|
| Translation Records | 71 | 74 |
| Products Without Category Mappings | 623 | 0 |

### Decision and Rationale

Completing the translation table enables consistent English-language
category reporting without removing products or their transactions.

The additional English labels were manually defined for this project.

### Final Output

`category_translation_cleaned.csv`

---

## 9. Sellers

### Cleaning Actions

- Converted ZIP code prefixes to strings.
- Standardized ZIP code prefixes to five characters.
- Verified city whitespace and lowercase formatting.
- Verified uppercase state formatting.
- Validated geolocation lookup coverage.

### Validation Results

| Metric | Value |
|---|---:|
| Total Sellers | 3,095 |
| Missing Values | 0 |
| Matched Geolocation Records | 3,087 |
| Unmatched Geolocation Records | 8 |
| Geolocation Match Rate | 99.74% |

### Decision and Rationale

Sellers with unmatched coordinates were retained to preserve
their associated transaction and performance information.

### Final Output

`sellers_cleaned.csv`

---

## 10. Payments

### Cleaning Actions

- Examined payment method distributions.
- Investigated zero-value payments.
- Aggregated payment values by order_id.
- Replaced two zero-installment values with missing values.
- Converted payment_installments to a nullable integer data type.
- Checked payment-to-order referential integrity.

### Validation Results

| Metric | Value |
|---|---:|
| Total Payment Records | 103,886 |
| Missing Installment Values | 2 |
| Zero-Value Payment Records | 9 |
| Orders With Zero Total Payment | 3 |
| Orders Without Payment Records | 1 |

The three orders with zero total payment were associated with
canceled orders.

### Decision and Rationale

Zero-installment values were treated as unknown because they
could not be reliably interpreted as valid installment counts.

Zero-value payments were retained because they may represent
legitimate transaction or cancellation-related conditions.

No artificial payment records were created for orders without
corresponding payments.

Multiple payment records associated with the same order were
preserved because customers may use multiple payment methods.

### Final Output

`payments_cleaned.csv`

---

## 11. Reviews

### Cleaning Actions

- Converted review timestamps to datetime data types.
- Validated review scores against the expected range of one to five.
- Checked for review answers recorded before review creation.
- Preserved optional missing review comments.
- Retained distinct review-order associations.

### Validation Results

| Metric | Value |
|---|---:|
| Total Review Records | 99,224 |
| Minimum Review Score | 1 |
| Maximum Review Score | 5 |
| Invalid Timestamp Sequences | 0 |
| Missing Comment Titles | 87,656 |
| Missing Comment Messages | 58,247 |

### Decision and Rationale

Written comments are optional information. Missing comment
titles and messages do not invalidate numerical review scores.

Repeated review identifiers were preserved when associated
with different orders.

The composite key consisting of review_id and order_id was
used to identify unique review-order associations.

### Final Output

`reviews_cleaned.csv`

---

## 12. Geolocation

### Cleaning Actions

- Removed exact duplicate rows.
- Standardized ZIP code prefixes to five characters.
- Identified coordinates outside an approximate Brazilian
  geographic bounding box.
- Removed 27 geographically inconsistent coordinate records.
- Standardized city whitespace.
- Validated city and state capitalization.
- Identified eight ZIP code prefixes associated with multiple states.
- Excluded ambiguous ZIP prefixes from the coordinate lookup source.
- Aggregated latitude and longitude using the median.

### Geographic Validation Boundaries

| Coordinate | Lower Bound | Upper Bound |
|---|---:|---:|
| Latitude | -34 | 6 |
| Longitude | -74 | -28 |

These boundaries provide an approximate geographic validity check.
They do not guarantee that every retained coordinate corresponds
to its recorded ZIP code or lies within Brazil's exact borders.

### Transformation Summary

| Processing Stage | Rows |
|---|---:|
| Original Geolocation Records | 1,000,163 |
| After Exact Duplicate Removal | 738,332 |
| After Invalid Coordinate Removal | 738,305 |
| After Ambiguous ZIP Exclusion | 737,733 |
| Final ZIP-Level Lookup Table | 19,003 |

A total of 261,831 exact duplicate rows and 27 invalid coordinate
records were removed.

Eight ZIP code prefixes with conflicting state associations
accounted for 572 additional records excluded from the lookup source.

### Median Aggregation

Multiple coordinate observations were available for individual
ZIP code prefixes.

The median latitude and longitude were calculated separately
for each remaining ZIP code prefix.

The median was selected because it is less sensitive to extreme
coordinate observations than the arithmetic mean.

The resulting coordinates represent approximate ZIP-level
locations rather than exact customer or seller addresses.

### Geographic Coverage

| Entity | Matched | Unmatched | Match Rate |
|---|---:|---:|---:|
| Customers | 99,088 | 353 | 99.65% |
| Sellers | 3,087 | 8 | 99.74% |

### Coverage and Data Quality Trade-Off

Ambiguous ZIP code prefixes were excluded to reduce the risk
of assigning potentially incorrect geographic coordinates.

This conservative approach reduced geographic coverage slightly.

An alternative approach would be to construct a lookup using
both ZIP code prefix and state, which could preserve more
geographic observations.

Unmatched customers and sellers remain in their respective
datasets and can be preserved through LEFT JOIN operations.

### Final Validation

- Unique ZIP code prefixes: 19,003
- Duplicate ZIP code prefixes: 0
- Missing Values: 0
- ZIP code prefix length: Five characters

### Final Output

`geolocation_cleaned.csv`

---

## 13. Reproducibility

The data cleaning workflow was executed from the beginning
after restarting the Jupyter Notebook kernel.

All nine processed CSV files were generated successfully.

The raw datasets remain separate from the processed datasets,
allowing the cleaning workflow to be reproduced without
modifying the original source files.

The processed CSV files were also checked for their expected
dimensions and remaining missing values.

CSV files do not preserve pandas data types automatically.
Appropriate data types must therefore be specified when
importing the datasets into PostgreSQL.

## 14. Data Limitations

Despite the cleaning and validation process, several limitations
remain:

- Some order timestamps are missing or chronologically inconsistent.
- Some product attributes remain unavailable.
- Certain customers and sellers have no matching coordinates.
- Geographic coordinates are approximate ZIP-level estimates.
- Statistical outliers may include both legitimate transactions
  and undetected data entry errors.
- Some orders have no associated item or payment records.
- Review and payment records may have one-to-many relationships
  with orders.

These limitations must be considered during business analysis,
statistical modeling, and dashboard development.

## 15. Conclusion

The data cleaning process prepared nine structured datasets
for relational database integration and downstream analysis.

Rather than removing every incomplete or unusual record,
the project applied context-dependent cleaning decisions
to preserve meaningful business information.

The resulting datasets provide a documented and reproducible
foundation for PostgreSQL database engineering, SQL analytics,
statistical analysis, and interactive business intelligence
dashboard development.

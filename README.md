
# E-Commerce Business Intelligence

## Project Overview

An end-to-end data analytics and business intelligence project
designed to analyze e-commerce performance, customer behavior,
and operational efficiency using real-world data.

## Business Objectives

- Analyze revenue trends and sales performance.
- Evaluate customer retention and repeat purchase behavior.
- Identify high-performing product categories.
- Investigate delivery performance and customer satisfaction.
- Develop data-driven business recommendations.

## Dataset

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains nine related datasets covering orders, customers,
products, sellers, payments, reviews, and geolocation information.

After data cleaning and transformation, 569,765 records were
successfully imported into nine PostgreSQL tables.

## Technology Stack

- Python (pandas, NumPy, Matplotlib, Seaborn)
- SQL and PostgreSQL
- Microsoft Power BI
- Microsoft Excel
- Git and GitHub
- Jupyter Notebook

## Project Structure

| Directory | Description |
|---|---|
| data/ | Raw and processed datasets |
| sql/ | SQL scripts and business analysis |
| src/ | Python scripts and data processing |
| notebooks/ | Exploratory data analysis |
| dashboard/ | Power BI dashboards |
| reports/ | Analytical reports and recommendations |
| docs/ | Technical documentation |

## Reproducing the Project

1. Download the Olist dataset and place the CSV files in `data/raw/`.
2. Install the Python dependencies from `requirements.txt`.
3. Run `notebooks/01_data_understanding.ipynb`.
4. Run `notebooks/02_data_cleaning.ipynb` to generate the processed datasets.
5. Create a PostgreSQL database named `ecommerce_bi`.
6. Execute the database schema creation script.
7. Import the processed CSV files using psql.

Run the following commands from the project root:

```bash
psql -U postgres -d ecommerce_bi -v ON_ERROR_STOP=1 -1 -f sql/01_create_tables.sql
psql -U postgres -d ecommerce_bi -v ON_ERROR_STOP=1 -1 -f sql/02_import_data.sql
```

The import script is intended for execution through psql because it
uses the `\copy` command.

Raw and processed datasets are excluded from version control.

## Project Status

Currently in Phase 4 — Database Engineering.

- [x] Phase 1 — Project Planning and Environment Setup
- [x] Phase 2 — Data Acquisition and Understanding
- [x] Phase 3 — Data Cleaning and Transformation
- [ ] Phase 4 — Database Engineering
  - [x] PostgreSQL database setup
  - [x] Database schema design
  - [x] Table creation and constraints
  - [x] CSV data import
  - [ ] Database validation
  - [ ] Entity Relationship Diagram (ERD)
  - [ ] Database documentation
- [ ] Phase 5 — SQL Business Analytics
- [ ] Phase 6 — Statistical Analysis
- [ ] Phase 7 — Power BI Dashboard
- [ ] Phase 8 — Business Recommendations
- [ ] Phase 9 — Portfolio and Resume

## Author

June Hwang

B.S. in Statistics, Computer Science Minor | Texas A&M University
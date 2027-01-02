CREATE TABLE customers (
    customer_id VARCHAR(32) PRIMARY KEY, 
    customer_unique_id VARCHAR(32) NOT NULL, 
    customer_zip_code_prefix VARCHAR(5)	NOT NULL, 
    customer_city TEXT NOT NULL,
    customer_state	CHAR(2)	NOT NULL
);
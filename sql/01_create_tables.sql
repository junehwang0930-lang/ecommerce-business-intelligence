    -- Database Schema Creation


    -- 1. Customers
    CREATE TABLE IF NOT EXISTS customers (
        customer_id VARCHAR(32) PRIMARY KEY,
        customer_unique_id VARCHAR(32) NOT NULL,
        customer_zip_code_prefix VARCHAR(5) NOT NULL,
        customer_city TEXT NOT NULL,
        customer_state CHAR(2) NOT NULL
    );


    -- 2. Sellers
    CREATE TABLE IF NOT EXISTS sellers (
        seller_id VARCHAR(32) PRIMARY KEY,
        seller_zip_code_prefix VARCHAR(5) NOT NULL,
        seller_city TEXT NOT NULL,
        seller_state CHAR(2) NOT NULL
    );


    -- 3. Geolocation
    CREATE TABLE IF NOT EXISTS geolocation (
        geolocation_zip_code_prefix VARCHAR(5) PRIMARY KEY,
        geolocation_lat DOUBLE PRECISION NOT NULL,
        geolocation_lng DOUBLE PRECISION NOT NULL
    );


    -- 4. Category Translation
    CREATE TABLE IF NOT EXISTS category_translation (
        product_category_name TEXT PRIMARY KEY,
        product_category_name_english TEXT NOT NULL
    );


    -- 5. Products
    CREATE TABLE IF NOT EXISTS products (
        product_id VARCHAR(32) PRIMARY KEY,
        product_category_name TEXT NOT NULL,
        product_name_length INTEGER,
        product_description_length INTEGER,
        product_photos_qty INTEGER,
        product_weight_g NUMERIC,
        product_length_cm NUMERIC,
        product_height_cm NUMERIC,
        product_width_cm NUMERIC,

        FOREIGN KEY (product_category_name)
            REFERENCES category_translation(product_category_name)
    );


    -- 6. Orders
    CREATE TABLE IF NOT EXISTS orders (
        order_id VARCHAR(32) PRIMARY KEY,
        customer_id VARCHAR(32) NOT NULL UNIQUE,
        order_status TEXT NOT NULL,
        order_purchase_timestamp TIMESTAMP NOT NULL,
        order_approved_at TIMESTAMP,
        order_delivered_carrier_date TIMESTAMP,
        order_delivered_customer_date TIMESTAMP,
        order_estimated_delivery_date DATE NOT NULL,
        invalid_carrier_sequence BOOLEAN NOT NULL,
        invalid_delivery_sequence BOOLEAN NOT NULL,
        missing_delivered_date BOOLEAN NOT NULL,

        FOREIGN KEY (customer_id)
            REFERENCES customers(customer_id)
    );


    -- 7. Order Items
    CREATE TABLE IF NOT EXISTS order_items (
        order_id VARCHAR(32) NOT NULL,
        order_item_id INTEGER NOT NULL,
        product_id VARCHAR(32) NOT NULL,
        seller_id VARCHAR(32) NOT NULL,
        shipping_limit_date TIMESTAMP NOT NULL,
        price NUMERIC(10,2) NOT NULL CHECK (price > 0),
        freight_value NUMERIC(10,2) NOT NULL CHECK (freight_value >= 0),

        PRIMARY KEY (order_id, order_item_id),

        FOREIGN KEY (order_id)
            REFERENCES orders(order_id),

        FOREIGN KEY (product_id)
            REFERENCES products(product_id),

        FOREIGN KEY (seller_id)
            REFERENCES sellers(seller_id)
    );


    -- 8. Payments
    CREATE TABLE IF NOT EXISTS payments (
        order_id VARCHAR(32) NOT NULL,
        payment_sequential INTEGER NOT NULL,
        payment_type TEXT NOT NULL,
        payment_installments INTEGER CHECK (payment_installments > 0),
        payment_value NUMERIC(10,2) NOT NULL CHECK (payment_value >= 0),

        PRIMARY KEY (order_id, payment_sequential),

        FOREIGN KEY (order_id)
            REFERENCES orders(order_id)
    );


    -- 9. Reviews
    CREATE TABLE IF NOT EXISTS reviews (
        review_id VARCHAR(32) NOT NULL,
        order_id VARCHAR(32) NOT NULL,
        review_score INTEGER NOT NULL CHECK (review_score BETWEEN 1 AND 5),
        review_comment_title TEXT,
        review_comment_message TEXT,
        review_creation_date TIMESTAMP NOT NULL,
        review_answer_timestamp TIMESTAMP NOT NULL,

        PRIMARY KEY (review_id, order_id),

        FOREIGN KEY (order_id)
            REFERENCES orders(order_id)
    );


\copy customers FROM 'data/processed/customers_cleaned.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy sellers FROM 'data/processed/sellers_cleaned.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy geolocation FROM 'data/processed/geolocation_cleaned.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy category_translation FROM 'data/processed/category_translation_cleaned.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy products FROM 'data/processed/products_cleaned.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy orders FROM 'data/processed/orders_cleaned.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy order_items FROM 'data/processed/order_items_cleaned.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy payments FROM 'data/processed/payments_cleaned.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy reviews FROM 'data/processed/reviews_cleaned.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
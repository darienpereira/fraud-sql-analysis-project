CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    transaction_time TIMESTAMP,
    merchant VARCHAR(100),
    country VARCHAR(50),
    amount DECIMAL(10,2),
    payment_method VARCHAR(20),
    is_fraud BOOLEAN
);
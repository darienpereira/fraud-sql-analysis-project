-- Query 1: View all transactions

SELECT *
FROM transactions;



-- Query 2: Identify fraudulent transactions

SELECT *
FROM transactions
WHERE is_fraud = TRUE;



-- Query 3: Calculate total number of fraud cases

SELECT COUNT(*) AS fraud_cases
FROM transactions
WHERE is_fraud = TRUE;



-- Query 4: Identify highest-value transactions

SELECT 
    customer_name,
    merchant,
    amount
FROM transactions
ORDER BY amount DESC;



-- Query 5: Analyse fraud cases by country

SELECT
    country,
    COUNT(*) AS fraud_cases
FROM transactions
WHERE is_fraud = TRUE
GROUP BY country
ORDER BY fraud_cases DESC;



-- Query 6: Analyse total spending by customer

SELECT
    customer_name,
    SUM(amount) AS total_spent
FROM transactions
GROUP BY customer_name
ORDER BY total_spent DESC;



-- Query 7: Identify high-value transactions above £1000

SELECT *
FROM transactions
WHERE amount > 1000
ORDER BY amount DESC;



-- Query 8: Identify transactions occurring during unusual hours

SELECT
    customer_name,
    merchant,
    transaction_time,
    amount
FROM transactions
WHERE EXTRACT(HOUR FROM transaction_time) >= 22
   OR EXTRACT(HOUR FROM transaction_time) <= 5;



-- Query 9: Summarise fraudulent vs legitimate transactions

SELECT
    is_fraud,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY is_fraud;
SELECT

    transaction_id,
    customer_name,
    merchant,
    country,
    amount,
    transaction_time,


    CASE

        -- Very high transaction amounts
        WHEN amount >= 5000
        THEN 'High Risk'


        -- Suspicious merchants
        WHEN merchant IN ('Crypto Exchange',
                          'Online Casino',
                          'Gaming Website')
        THEN 'High Risk'


        -- Foreign high-value transactions
        WHEN country <> 'UK'
        AND amount >= 1000
        THEN 'Medium Risk'


        -- Late night transactions
        WHEN EXTRACT(HOUR FROM transaction_time) >= 22
        OR EXTRACT(HOUR FROM transaction_time) <= 5
        THEN 'Medium Risk'


        ELSE 'Low Risk'

    END AS risk_level


FROM transactions;
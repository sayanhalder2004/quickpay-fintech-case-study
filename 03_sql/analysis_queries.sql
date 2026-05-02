-- 1. Count transactions by status
-- This groups everything into buckets (Success, Failed, etc.) and counts them.
SELECT 
    status, 
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY status;


-- 2. Calculate total captured GMV by merchant
-- We filter for 'Success' to only get the captured money, then add up the USD amounts.
SELECT 
    merchant_name, 
    SUM(amount_usd) AS total_captured_gmv
FROM transactions
WHERE status = 'Success'
GROUP BY merchant_name;


-- 3. Show top 10 merchants by captured GMV
-- Same as above, but we sort the totals from highest to lowest and only keep the top 10.
SELECT 
    merchant_name, 
    SUM(amount_usd) AS total_captured_gmv
FROM transactions
WHERE status = 'Success'
GROUP BY merchant_name
ORDER BY total_captured_gmv DESC
LIMIT 10;


-- 4. Show daily GMV and successful transaction count
-- We group by the date, add up the money, and count the rows for successful transactions.
SELECT 
    transaction_date, 
    SUM(amount_usd) AS daily_gmv, 
    COUNT(*) AS success_count
FROM transactions
WHERE status = 'Success'
GROUP BY transaction_date
ORDER BY transaction_date;


-- 5. Find merchants with chargeback ratio above 1%
-- We use a math trick to divide the number of chargebacks by the total transactions.
SELECT 
    merchant_name,
    (SUM(CASE WHEN status = 'Chargeback' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS chargeback_ratio
FROM transactions
GROUP BY merchant_name
HAVING (SUM(CASE WHEN status = 'Chargeback' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) > 1.0;


-- 6. Find regions with average risk score above 50 and more than 20 transactions
-- We check the average risk score and make sure the region has enough volume to matter.
SELECT 
    gateway_region, 
    AVG(risk_score) AS avg_risk, 
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY gateway_region
HAVING AVG(risk_score) > 50 AND COUNT(*) > 20;


-- 7. Find users with 3 or more failed or chargeback transactions on the same day
-- We filter for the bad statuses, group by the user and the date, and flag the repeat offenders.
SELECT 
    user_id, 
    transaction_date, 
    COUNT(*) AS bad_txn_count
FROM transactions
WHERE status IN ('Failed', 'Chargeback')
GROUP BY user_id, transaction_date
HAVING COUNT(*) >= 3;


-- 8. Show chargeback count, unique affected users, and chargeback amount by merchant
-- We filter for chargebacks only, then use 'DISTINCT' so we don't double-count users.
SELECT 
    merchant_name,
    COUNT(*) AS chargeback_count,
    COUNT(DISTINCT user_id) AS unique_users,
    SUM(amount_usd) AS total_chargeback_amount
FROM transactions
WHERE status = 'Chargeback'
GROUP BY merchant_name;
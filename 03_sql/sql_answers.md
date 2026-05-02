# SQL Answers

## Q1
### Query
SELECT status, COUNT(*) AS transaction_count FROM transactions GROUP BY status;
### Result Summary
This query groups all transactions into their respective status categories (like Captured or Failed) and counts the total number of records falling into each bucket.

## Q2
### Query
SELECT merchant_name, SUM(amount_usd) AS total_captured_gmv FROM transactions WHERE status = 'Success' GROUP BY merchant_name;
### Result Summary
This query filters the data to include only successful transactions, then calculates the total money (GMV) in USD, grouped by each individual merchant.

## Q3
### Query
SELECT merchant_name, SUM(amount_usd) AS total_captured_gmv FROM transactions WHERE status = 'Success' GROUP BY merchant_name ORDER BY total_captured_gmv DESC LIMIT 10;
### Result Summary
This query identifies the highest-earning merchants by summing the USD amount of successful transactions, sorting the results from highest to lowest, and restricting the output to only the top 10.

## Q4
### Query
SELECT transaction_date, SUM(amount_usd) AS daily_gmv, COUNT(*) AS success_count FROM transactions WHERE status = 'Success' GROUP BY transaction_date ORDER BY transaction_date;
### Result Summary
This query tracks daily performance by grouping successful transactions by their date, calculating the total daily money in USD, and counting the number of successful transactions that occurred on each day.

## Q5
### Query
SELECT merchant_name, (SUM(CASE WHEN status = 'Chargeback' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS chargeback_ratio FROM transactions GROUP BY merchant_name HAVING (SUM(CASE WHEN status = 'Chargeback' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) > 1.0;
### Result Summary
This query calculates the percentage of transactions that resulted in a chargeback for each merchant, and only shows merchants whose chargeback ratio is strictly above 1%.

## Q6
### Query
SELECT gateway_region, AVG(risk_score) AS avg_risk, COUNT(*) AS total_transactions FROM transactions GROUP BY gateway_region HAVING AVG(risk_score) > 50 AND COUNT(*) > 20;
### Result Summary
This query evaluates regional risk by calculating the average risk score per region, returning only those regions with an average risk score over 50 and a transaction volume greater than 20.

## Q7
### Query
SELECT user_id, transaction_date, COUNT(*) AS bad_txn_count FROM transactions WHERE status IN ('Failed', 'Chargeback') GROUP BY user_id, transaction_date HAVING COUNT(*) >= 3;
### Result Summary
This query flags potentially problematic users by identifying individuals who have 3 or more transactions marked as 'Failed' or 'Chargeback' on the exact same date.

## Q8
### Query
SELECT merchant_name, COUNT(*) AS chargeback_count, COUNT(DISTINCT user_id) AS unique_users, SUM(amount_usd) AS total_chargeback_amount FROM transactions WHERE status = 'Chargeback' GROUP BY merchant_name;
### Result Summary
This query provides a view of chargeback impact per merchant by counting the total number of chargebacks, calculating the distinct number of unique users involved, and summing the total lost money in USD.
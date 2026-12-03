
-- Coach Performance & Incentive Analysis
-- Database: coach_performance
-- Tools: MySQL and Metabase
-- Dataset: Synthetic sample data

-- 1. Total clients assigned to each coach
SELECT
    c.coach_id,
    c.coach_name,
    COUNT(cl.client_id) AS total_clients
FROM coaches c
LEFT JOIN clients cl ON c.coach_id = cl.coach_id
GROUP BY c.coach_id, c.coach_name
ORDER BY total_clients DESC;


-- 2. Average and total weight loss by coach
-- Uses the latest recorded weight for each client
WITH latest_weight AS (
    SELECT
        client_id,
        weight_kg,
        ROW_NUMBER() OVER (
            PARTITION BY client_id
            ORDER BY log_date DESC, log_id DESC
        ) AS rn
    FROM weight_logs
)
SELECT
    c.coach_id,
    c.coach_name,
    COUNT(cl.client_id) AS clients_with_weight_logs,
    ROUND(AVG(cl.starting_weight - lw.weight_kg), 2) AS avg_weight_loss_kg,
    ROUND(SUM(cl.starting_weight - lw.weight_kg), 2) AS total_weight_loss_kg
FROM coaches c
JOIN clients cl ON c.coach_id = cl.coach_id
JOIN latest_weight lw ON cl.client_id = lw.client_id
WHERE lw.rn = 1
GROUP BY c.coach_id, c.coach_name
ORDER BY avg_weight_loss_kg DESC;


-- 3. Client status summary by coach
SELECT
    c.coach_id,
    c.coach_name,
    COUNT(cl.client_id) AS total_clients,
    SUM(CASE WHEN cl.current_status = 'Active' THEN 1 ELSE 0 END) AS active_clients,
    SUM(CASE WHEN cl.current_status = 'Completed' THEN 1 ELSE 0 END) AS completed_clients,
    SUM(CASE WHEN cl.current_status = 'Dropped' THEN 1 ELSE 0 END) AS dropped_clients,
    ROUND(
        SUM(CASE WHEN cl.current_status = 'Active' THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(cl.client_id), 0), 2
    ) AS active_client_percentage
FROM coaches c
LEFT JOIN clients cl ON c.coach_id = cl.coach_id
GROUP BY c.coach_id, c.coach_name
ORDER BY active_client_percentage DESC;


-- 4. Client drop-off percentage by coach
SELECT
    c.coach_id,
    c.coach_name,
    COUNT(cl.client_id) AS total_clients,
    SUM(CASE WHEN cl.current_status = 'Dropped' THEN 1 ELSE 0 END) AS dropped_clients,
    ROUND(
        SUM(CASE WHEN cl.current_status = 'Dropped' THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(cl.client_id), 0), 2
    ) AS drop_off_percentage
FROM coaches c
LEFT JOIN clients cl ON c.coach_id = cl.coach_id
GROUP BY c.coach_id, c.coach_name
HAVING COUNT(cl.client_id) > 0
ORDER BY drop_off_percentage DESC;


-- 5. Coach-wise incentive summary
SELECT
    c.coach_id,
    c.coach_name,
    COUNT(p.payout_id) AS payout_records,
    ROUND(SUM(p.incentive_amount), 2) AS total_incentives,
    ROUND(AVG(p.incentive_amount), 2) AS avg_monthly_incentive,
    SUM(CASE WHEN p.payout_status = 'Paid' THEN 1 ELSE 0 END) AS paid_months
FROM coaches c
JOIN incentive_payouts p ON c.coach_id = p.coach_id
GROUP BY c.coach_id, c.coach_name
ORDER BY total_incentives DESC;


-- 6. Monthly incentive expenditure
SELECT
    DATE_FORMAT(payout_month, '%Y-%m') AS payout_month,
    COUNT(payout_id) AS total_payouts,
    ROUND(SUM(incentive_amount), 2) AS total_incentive,
    ROUND(AVG(incentive_amount), 2) AS avg_incentive
FROM incentive_payouts
GROUP BY DATE_FORMAT(payout_month, '%Y-%m')
ORDER BY payout_month;


-- 7. Rank coaches by number of clients
SELECT
    c.coach_id,
    c.coach_name,
    COUNT(cl.client_id) AS total_clients,
    DENSE_RANK() OVER (
        ORDER BY COUNT(cl.client_id) DESC
    ) AS coach_rank
FROM coaches c
LEFT JOIN clients cl ON c.coach_id = cl.coach_id
GROUP BY c.coach_id, c.coach_name
ORDER BY coach_rank;

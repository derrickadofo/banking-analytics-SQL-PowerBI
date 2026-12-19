-- ============================================================================
-- View: v_merchant_basket_pairs
-- Purpose: Computes co-purchase affinity (Shared Customers, Confidence, Lift)
--          between merchant pairs for Power BI Page 2 (Merchant Basket Analysis)
-- ============================================================================

CREATE OR REPLACE VIEW v_merchant_basket_pairs AS
WITH customer_merchants AS (
    SELECT DISTINCT
        customer_key,
        merchant_key
    FROM fact_transactions
    WHERE merchant_key IS NOT NULL
),
total_baskets AS (
    SELECT COUNT(DISTINCT customer_key)::NUMERIC AS total_customers
    FROM customer_merchants
),
merchant_counts AS (
    SELECT
        merchant_key,
        COUNT(DISTINCT customer_key)::NUMERIC AS cust_count
    FROM customer_merchants
    GROUP BY merchant_key
),
pair_counts AS (
    SELECT
        a.merchant_key AS merchant_a_key,
        b.merchant_key AS merchant_b_key,
        COUNT(DISTINCT a.customer_key)::NUMERIC AS shared_customers
    FROM customer_merchants a
    JOIN customer_merchants b
      ON a.customer_key = b.customer_key
     AND a.merchant_key < b.merchant_key
    GROUP BY a.merchant_key, b.merchant_key
    HAVING COUNT(DISTINCT a.customer_key) >= 10
)
SELECT
    p.merchant_a_key,
    ma.merchant_name AS merchant_a_name,
    p.merchant_b_key,
    mb.merchant_name AS merchant_b_name,
    ma.merchant_name || ' + ' || mb.merchant_name AS pair_label,
    p.shared_customers::INT AS shared_customers,
    ROUND(p.shared_customers / mc_a.cust_count, 4) AS confidence_a_to_b,
    ROUND(
        (p.shared_customers / t.total_customers)
        / ((mc_a.cust_count / t.total_customers) * (mc_b.cust_count / t.total_customers)),
        2
    ) AS lift_score
FROM pair_counts p
JOIN merchant_counts mc_a ON p.merchant_a_key = mc_a.merchant_key
JOIN merchant_counts mc_b ON p.merchant_b_key = mc_b.merchant_key
JOIN dim_merchant ma ON p.merchant_a_key = ma.merchant_key
JOIN dim_merchant mb ON p.merchant_b_key = mb.merchant_key
CROSS JOIN total_baskets t
ORDER BY lift_score DESC, shared_customers DESC;

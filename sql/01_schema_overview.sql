-- ============================================================================
-- PostgreSQL Star Schema Reference (Power BI Data Warehouse)
-- ============================================================================

-- Dimensions
-- dim_customer (customer_key, customer_name, city, credit_score, credit_tier, created_date)
-- dim_account  (account_key, account_type, card_count, card_segment, has_credit_card, has_debit_card, latest_card_expiration)
-- dim_date     (date_key, full_date, year, quarter, month_num, month_short, day_name, day_of_week, is_weekend)
-- dim_merchant (merchant_key, merchant_name, city)

-- Facts
-- fact_transactions     (transaction_key, account_key, branch_key, customer_key, date_key, merchant_key, amount_usd)
-- fact_account_balances (account_key, branch_key, customer_key, open_date_key, balance_usd)
-- fact_loans            (loan_key, branch_key, customer_key, start_date_key, loan_amount, interest_rate)

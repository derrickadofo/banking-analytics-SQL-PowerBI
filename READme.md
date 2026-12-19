# Executive Banking Analytics & Merchant Basket Dashboard

![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-Data%20Analysis-0EA5E9?style=for-the-badge)
![SVG](https://img.shields.io/badge/UI-Custom%20SVG%20Layouts-0B1528?style=for-the-badge)

An end-to-end **Banking Analytics & Cross-Sell Intelligence** solution built with **PostgreSQL** and **Power BI**. It features a clean Star Schema, custom dark-navy/cyan SVG canvas layouts (`#0B1528`, `#0F172A`, `#38BDF8`, `#0EA5E9`), advanced DAX measures, and a 3-page executive report covering portfolio health, merchant basket affinity, and strategic cross-sell actions.

---

## 📊 Dashboard Pages

### Page 1: Executive Banking Overview
![Executive Banking Overview](assets/screenshots/page1_overview.png)
- **KPIs:** Total Spend (`$5.00B`), Total Balance (`$7.51B`), Active Loan Volume (`$4.50B`), Avg Credit Score (`574.49`)
- **Visuals:**
  - Transaction Spend Trend (YTD vs. Prior Year)
  - Account Balances by Account Type (Checking, Savings, Business)
  - Loan Portfolio & Weighted Avg Interest Rate
  - Branch Performance (Volume vs. Balances)

### Page 2: Customer Spend & Merchant Affinity
![Customer Spend & Merchant Affinity](assets/screenshots/page2_merchant_affinity.png)
- **KPIs:** Total Baskets (`39K`), Shared Pairs >= 10 (`21`), Avg Lift Score (`8.99`), Top Confidence % (`5.24%`)
- **Visuals:**
  - Top 10 Co-Purchased Merchant Pairs (by Lift)
  - Spend by Card Segment (`No Card`, `Debit`, `Credit`, `Credit, Debit`)
  - Merchant Pair Opportunity Scatter Plot (Confidence vs. Lift Score)
  - Partnership Shortlist (Top 15 Pairs)

### Page 3: Strategic Fazit & Growth Opportunities
![Strategic Fazit & Growth Opportunities](assets/screenshots/page3_strategic_fazit.png)
- **KPIs:** Customers Without Account (`11K`), High-Balance No-Card (`16K`), Prime Tier Share % (`18.08%`), Cross-Sell Potential (`21K`)
- **Visuals:**
  - Upsell Pipeline: High-Balance Accounts Without Cards
  - Credit Score Tier vs. Loan & Balance Exposure
  - Inactive / No-Account Customers by City
  - Executive Summary & Recommended Actions

---

## 🗂 Repository Structure

```text
banking-analytics-SQL-PowerBI/
├── assets/
│   ├── screenshots/         # Exported dashboard PNGs (Pages 1–3)
│   └── svg/                 # Custom SVG background layouts (Pages 1–3)
├── dax/
│   └── measures.dax         # Complete DAX measure library organized by page
├── powerbi/
│   └── .gitkeep             # Place your .pbix file here (banking_analytics.pbix)
├── sql/
│   ├── 01_schema_overview.sql
│   └── 02_v_merchant_basket_pairs.sql
├── .gitignore
├── LICENSE
└── README.md
```

---

## 🏗️ Data Model (Star Schema)

- **Fact Tables:**
  - `fact_transactions` (`transaction_key`, `account_key`, `branch_key`, `customer_key`, `date_key`, `merchant_key`, `amount_usd`)
  - `fact_account_balances` (`account_key`, `branch_key`, `customer_key`, `open_date_key`, `balance_usd`)
  - `fact_loans` (`loan_key`, `branch_key`, `customer_key`, `start_date_key`, `loan_amount`, `interest_rate`)
- **Dimension Tables:**
  - `dim_customer` (`customer_key`, `customer_name`, `city`, `credit_score`, `credit_tier`, `created_date`)
  - `dim_account` (`account_key`, `account_type`, `card_count`, `card_segment`, `has_credit_card`, `has_debit_card`, `latest_card_expiration`, `Card Mix`)
  - `dim_date` (`date_key`, `full_date`, `year`, `quarter`, `month_num`, `month_short`, `day_name`, `day_of_week`, `is_weekend`)
  - `dim_merchant` (`merchant_key`, `merchant_name`, `city`)
- **Disconnected Analysis View:**
  - `v_merchant_basket_pairs` (PostgreSQL view for merchant co-purchase lift, confidence, and shared customer counts)

---

## 🚀 How to Use

1. **Clone this repository:**
   ```bash
   git clone https://github.com/derrickadofo/banking-analytics-SQL-PowerBI.git
   cd banking-analytics-SQL-PowerBI
   ```
2. **PostgreSQL Setup:**
   - Run the scripts in `sql/` against your banking database to create the analytical views.
3. **Power BI Setup:**
   - Open your `.pbix` file from `powerbi/` and connect it to your PostgreSQL instance.
   - Import the measures from `dax/measures.dax`.
   - Use the SVG backgrounds in `assets/svg/` for the 3 report pages.

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
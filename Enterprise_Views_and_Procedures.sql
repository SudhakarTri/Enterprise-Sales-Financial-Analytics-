/* ============================================================================
   ENTERPRISE FINANCIAL ANALYTICS - VIEWS, PROCEDURES, & WINDOW FUNCTIONS
   Description: This script builds the backend database architecture, automating 
   Net Sales calculations (accounting for pre/post-invoice deductions) and 
   creating dynamic stored procedures for reporting.
   ============================================================================ */

/* ----------------------------------------------------------------------------
   PART 1: DATABASE VIEWS FOR NET SALES AUTOMATION
   ---------------------------------------------------------------------------- */

-- 1.1 View to Calculate Pre-Invoice Deductions
CREATE VIEW `sales_preinv_discount` AS
SELECT 
    s.date, 
    s.fiscal_year,
    s.customer_code,
    c.market,
    s.product_code, 
    p.product, 
    p.variant, 
    s.sold_quantity, 
    g.gross_price as gross_price_per_item,
    ROUND(s.sold_quantity * g.gross_price, 2) as gross_price_total,
    pre.pre_invoice_discount_pct
FROM fact_sales_monthly s
JOIN dim_customer c ON s.customer_code = c.customer_code
JOIN dim_product p ON s.product_code = p.product_code
JOIN fact_gross_price g ON g.fiscal_year = s.fiscal_year AND g.product_code = s.product_code
JOIN fact_pre_invoice_deductions as pre ON pre.customer_code = s.customer_code AND pre.fiscal_year = s.fiscal_year;


-- 1.2 View to Calculate Post-Invoice Deductions
CREATE VIEW `sales_postinv_discount` AS
SELECT 
    s.date, 
    s.fiscal_year,
    s.customer_code, 
    s.market,
    s.product_code, 
    s.product, 
    s.variant,
    s.sold_quantity, 
    s.gross_price_total,
    s.pre_invoice_discount_pct,
    (s.gross_price_total - s.pre_invoice_discount_pct * s.gross_price_total) as net_invoice_sales,
    (po.discounts_pct + po.other_deductions_pct) as post_invoice_discount_pct
FROM sales_preinv_discount s
JOIN fact_post_invoice_deductions po
    ON po.customer_code = s.customer_code 
    AND po.product_code = s.product_code 
    AND po.date = s.date;


-- 1.3 Final View: Net Sales Calculation
CREATE VIEW `net_sales` AS
SELECT 
    *, 
    net_invoice_sales * (1 - post_invoice_discount_pct) as net_sales
FROM sales_postinv_discount;


/* ----------------------------------------------------------------------------
   PART 2: STORED PROCEDURES FOR DYNAMIC REPORTING
   ---------------------------------------------------------------------------- */

-- 2.1 Dynamic Procedure: Top N Markets by Net Sales
DELIMITER $$
CREATE PROCEDURE `get_top_n_markets_by_net_sales`(
    in_fiscal_year INT,
    in_top_n INT
)
BEGIN
    SELECT 
        market, 
        ROUND(SUM(net_sales)/1000000, 2) as net_sales_mln
    FROM net_sales
    WHERE fiscal_year = in_fiscal_year
    GROUP BY market
    ORDER BY net_sales_mln DESC
    LIMIT in_top_n;
END $$
DELIMITER ;


-- 2.2 Dynamic Procedure: Top N Customers by Net Sales for a Specific Market
DELIMITER $$
CREATE PROCEDURE `get_top_n_customers_by_net_sales`(
    in_market VARCHAR(45),
    in_fiscal_year INT,
    in_top_n INT
)
BEGIN
    SELECT 
        customer, 
        ROUND(SUM(net_sales)/1000000, 2) as net_sales_mln
    FROM net_sales s
    JOIN dim_customer c ON s.customer_code = c.customer_code
    WHERE s.fiscal_year = in_fiscal_year 
      AND s.market = in_market
    GROUP BY customer
    ORDER BY net_sales_mln DESC
    LIMIT in_top_n;
END $$
DELIMITER ;


-- 2.3 Dynamic Procedure: Top N Products per Division using DENSE_RANK() Window Function
DELIMITER $$
CREATE PROCEDURE `get_top_n_products_per_division_by_qty_sold`(
    in_fiscal_year INT,
    in_top_n INT
)
BEGIN
    WITH cte1 AS (
        SELECT
            p.division,
            p.product,
            SUM(sold_quantity) as total_qty
        FROM fact_sales_monthly s
        JOIN dim_product p ON p.product_code = s.product_code
        WHERE fiscal_year = in_fiscal_year
        GROUP BY p.product
    ),            
    cte2 AS (
        SELECT 
            *,
            DENSE_RANK() OVER (PARTITION BY division ORDER BY total_qty DESC) as drnk
        FROM cte1
    )
    SELECT * FROM cte2 WHERE drnk <= in_top_n;
END $$
DELIMITER ;


/* ----------------------------------------------------------------------------
   PART 3: ADVANCED ANALYTICS & WINDOW FUNCTIONS
   ---------------------------------------------------------------------------- */

-- 3.1 Customer-wise Net Sales Distribution Percentage per Region (FY 2021)
WITH cte1 AS (
    SELECT 
        c.customer,
        c.region,
        ROUND(SUM(net_sales)/1000000, 2) as net_sales_mln
    FROM net_sales n
    JOIN dim_customer c ON n.customer_code = c.customer_code
    WHERE fiscal_year = 2021
    GROUP BY c.customer, c.region
)
SELECT
    *,
    net_sales_mln * 100 / SUM(net_sales_mln) OVER (PARTITION BY region) as pct_share_region
FROM cte1
ORDER BY region, pct_share_region DESC;


-- Retail Sales & Profit Performance Analysis | Author: AHAN RAJ

-- 1. Overall Business Performance & Profit Margin %
SELECT
   ROUND(SUM(Sales), 2) AS total_sales,
   ROUND(SUM(Profit), 2) AS total_profit,
   SUM(Quantity) AS total_quantity,
   ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS profit_margin_pct
FROM superstore;

-- 2. Regional Performance & Profit Margin Comparison
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS profit_margin_pct
FROM superstore
GROUP BY Region
ORDER BY profit_margin_pct ASC;

-- 3. Bottom 5 Sub-Categories by Profit (Loss Makers)
SELECT
    Category,
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount) * 100, 2) AS avg_discount_pct
FROM superstore
GROUP BY Category, `Sub-Category`
ORDER BY total_profit ASC
LIMIT 5;

-- 4. Impact of Discount Tiers on Profitability
SELECT
    CASE
        WHEN Discount = 0 THEN '0% (No Discount)'
        WHEN Discount > 0 AND Discount <= 0.20 THEN '1% - 20%'
        WHEN Discount > 0.20 AND Discount <= 0.40 THEN '21% - 40%'
        ELSE 'Above 40%'
    END AS discount_tier,
    COUNT(*) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS profit_margin_pct
FROM superstore
GROUP BY discount_tier
ORDER BY profit_margin_pct DESC;
-- =============================================
-- PRODUCT ANALYSIS
-- Superstore Dataset
-- =============================================

-- Query 1--> sales & profit by category

select category,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profit
from store
group by category
order by tot_sales desc ;

-- Query 2--> sales & profit by category & sub-category

select category,subcategory,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profit
from store
group by category,subcategory
having round(sum(profit), 2) < 0
order by tot_sales desc ;

-- Query 3--> Top 10 & Bottom 10 Products

(select productname,category,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profit,
'Top 10 ' as category_type
from store
group by productname,category
order by  tot_profit desc
limit 10)
union all(
select productname,category,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profit,
'Bottom 10 ' as category_type
from store
group by productname,category
order by  tot_profit asc
limit 10)
order by tot_profit desc;

-- Summary: Category & Sub-Category with Profit Margin

SELECT Category, SubCategory,
  ROUND(SUM(Sales), 2) AS tot_sales,
  ROUND(SUM(Profit), 2) AS tot_profit,
  ROUND(AVG(Discount), 2) AS avg_discount,
  ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin
FROM store
GROUP BY Category, SubCategory
ORDER BY profit_margin DESC;
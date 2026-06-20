-- =============================================
-- REGIONAL PERFORMANCE ANALYSIS
-- Superstore Dataset
-- =============================================

-- Query 1 --> sales & profit by region

select region ,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profits
from store
group by region
order by tot_sales desc;

-- Query 2 --> sales & profit by region & category

select region, category,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profits
from store
group by region,category
order by tot_sales desc;

-- Query 3 --> Discount Impact by Region & Category

select region, category,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profits,
round(avg(discount), 2) as avg_discount
from store
group by region,category
order by tot_sales desc;

-- Summary: Region & Category with Profit Margin

select region, category,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profits,
round(avg(discount), 2) as avg_discount,
round(sum(profit) / sum(sales) * 100 , 2) as profit_margin
from store
group by region,category
order by tot_sales desc

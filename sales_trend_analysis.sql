-- =============================================
-- SALES TREND ANALYSIS
-- Superstore Dataset
-- =============================================

-- Query 1 --> Total sales and Profit by year

select 
year(orderdate) as year,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profits
from store
group by year
order by year;

-- Query 2--> Monthly Sales Trend

select 
year(OrderDate) as year,
month(OrderDate) as month,
round(sum(sales), 2) as tot_sales,
round(sum(profit),2) as tot_profit,
round(avg(discount), 2) as avg_discount
from store 
group by year, month 
order by tot_profit desc
limit 5;

-- Query 3--> Loss making months 

select 
year(OrderDate) as year,
month(OrderDate) as month,
round(sum(sales), 2) as tot_sales,
round(sum(profit),2) as tot_profit,
round(avg(discount), 2) as avg_discount
from store 
group by year, month 
having tot_profit < 0
order by tot_profit asc;

-- Summary: Yearly Sales with Profit Margin

select 
year(orderdate) as year,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profits,
round(avg(discount), 2) as avg_discount,
round(sum(profit) / sum(sales) * 100 , 2) as profit_margin
from store
group by year
order by year;


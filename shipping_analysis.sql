
-- =============================================
-- SHIPPING ANALYSIS
-- Superstore Dataset
-- =============================================

-- Complete Shipping Summary
-- Shows orders, sales, profit, discount, 
-- delivery days and profit margin by ship mode


select shipmode,
count(orderid) as tot_orders,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profits,
round(avg(discount), 2) as avg_discount,
round(avg(datediff(str_to_date(shipdate, '%m/%d/%Y'), 
orderdate))) as avg_delivery_days,
round(sum(profit) / sum(sales) * 100,2) as profit_margin
from store
group by shipmode
order by tot_orders desc ;




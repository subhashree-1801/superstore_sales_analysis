


-- Query 1 —> Sales & Profit by Segment

select segment ,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profit,
round(sum(profit) / sum(sales) * 100, 2) as profit_margin
from store
group by segment
order by tot_sales desc;

-- Query 2 — >Segment + Category Combination

select segment ,category,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profit
from store
group by segment,category
order by tot_sales desc;

-- Query 3 —> Average Discount by Segment

select segment,
round(avg(discount), 2) as avg_discount
from store
group by segment;

--  Query 4 --> Combined Segment Summary

select segment ,
round(sum(sales), 2) as tot_sales,
round(sum(profit), 2) as tot_profit,
round(avg(discount), 2) as avg_discount,
round(sum(profit) / sum(sales) * 100, 2) as profit_margin
from store
group by segment
order by tot_sales desc;



/* Analyze the yearly performance of products by comparing their sales
to both the average sales performance of the product and the previous year's sales */
with yearly_sales_products as (
select  
year(f.order_date) as 'year',
p.product_name,
SUM(f.sales_amount) as total_sales
from gold.fact_sales f
left join gold.dim_products p on
f.product_key = p.product_key
where f.order_date is not null
group by p.product_name ,year(f.order_date)
)select * , 
avg(total_sales) over(partition by product_name) as avg_product_sales,
(total_sales - avg(total_sales) over(partition by product_name)) as diff_avg,

case when (total_sales - avg(total_sales) over(partition by product_name))  > 0 then 'Above avg'
	 when (total_sales - avg(total_sales) over(partition by product_name))  < 0 then 'Below avg'
	 else 'Avg'
end as avg_indecator ,
total_sales - LAG(total_sales,1,NULL) over(partition by product_name order by year)  as diff_from_the_past_year,
case when total_sales - LAG(total_sales,1,NULL) over(partition by product_name order by year) > 0 then 'Sales up'
	 when total_sales - LAG(total_sales,1,NULL) over(partition by product_name order by year) < 0 then 'Sales down'
	 else '--'
end as sales_staus
from yearly_sales_products
order by product_name,year; 
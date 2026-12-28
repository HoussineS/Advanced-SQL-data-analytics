
with catgegory_sales as(
select 
p.category_name,
SUM(sales_amount) as total
from gold.fact_sales f
left join gold.dim_products p 
on f.product_key = p.product_key
group by p.category_name)
select  * ,
SUM(total) over() overall_sales ,
concat(Round((cast(total as float)/ SUM(total) over())*100,2),'%')as part
from catgegory_sales
ORDER BY total DESC;

--category_name	total	overall_sales	part
--Bikes			28316272	29356250	96.46%
--Accessories	700262		29356250	2.39%
--Clothing		339716		29356250	1.16%
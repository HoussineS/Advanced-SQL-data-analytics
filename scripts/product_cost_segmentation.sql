-- Data segmetation
-- Segment ther productys by there cots range and count how may products fall in at that range



with product_cost_range as (
select 
product_key,
product_name,
product_cost,
case when  product_cost < 100 then 'Low cost'
	 when product_cost between 100 and 500 then 'Normal Cost'
	 when product_cost between 500 and 1000 then 'Hight	Cost'
	 else 'Very hight cost'
end as cost_category
from gold.dim_products)



select cost_category,count(*) as nb_of_products from product_cost_range
group by cost_category
order by nb_of_products desc
;
--cost_category	nb_of_products
--Low cost			110
--Normal Cost		101
--Hight Cost		45
--Very hight cost	39
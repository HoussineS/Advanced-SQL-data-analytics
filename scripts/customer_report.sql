/*

Customer Report

Purpose:
- This report consolidates key customer metrics and behaviors

Highlights:
1. Gathers essential fields such as names, ages, and transaction details.
2. Segments customers into categories (VIP, Regular, New) and age groups.
3. Aggregates customer-level metrics:
- total orders
- total sales
- total quantity purchased
- total products
- lifespan (in months)
4. Calculates valuable KPIs:
- recency (months since last order)
- average order value
- average monthly spend

*/
create view gold.customers_report as 
with base_query as (
select 
case when len(trim(c.first_name))=0 and len(trim(c.last_name)) = 0 then 
		'UNKOWN NAME'
	ELSE
concat(c.first_name,' ',c.last_name) 
END as customer_name,
c.customer_key,
Datediff(YEAR,c.birthdate,GETDATE()) AS age ,
s.order_number,
s.product_key,
s.order_date,
s.sales_amount,
s.quantity from gold.dim_customers c
right join gold.fact_sales s 
on c.customer_key = s.customer_key and s.order_date is not null
)
 , customer_mesuers as(
select 
	customer_name ,
	age ,
	count(distinct order_number) as total_orders ,
	sum(sales_amount) as total_sales,
	sum(quantity) as total_quantity,
	count(distinct product_key) as total_product,
	coalesce(datediff(month,min(order_date),max(order_date)),0) as lifespan,
	max(order_date) as last_order_date
from base_query
group by customer_key ,customer_name,age
)



-- Age categories

--	Under 18	
--Kids & Teens
--	18–34
--Young Adults
--	35–54
--Mid-Life Adults
--	55+

select customer_name ,
	age ,
	total_orders ,
	total_sales,
	total_quantity,
	total_product,
	 lifespan,
	case when age is null then 'n/a'
		 when age <18 then 'Teens'
		 when age >=18 and age<=34 then 'Young adluts'
		 when age>34 and age<=54 then 'Mid-Life Adluts'
		else 'Seniors'
	end as age_category,
	case when lifespan >=12 and total_sales >=5000 then 'VIP'
		 when lifespan >=12 and total_sales < 5000 then 'Regular'
		 else 'NEW'
	END AS customer_segment,
	datediff(month,last_order_date,getdate()) as 'recency',
	--avg order value per customer
	case when total_orders = 0 or total_orders is null then 0
		 else total_sales / total_orders 
	end as avg_order_amount,
	--avg months spending
	case when lifespan is null or lifespan = 0 then 0
		 else total_sales / lifespan 
	end as month_spending
from customer_mesuers




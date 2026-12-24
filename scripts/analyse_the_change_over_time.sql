-- Analysign ternd Chnage over time

select  YEAR(order_date) as 'Year' ,
		SUM(sales_amount) as total_sales 
from gold.fact_sales
where Year(order_date) is not null
group by YEAR(order_date)
order by YEAR(order_date)
;

--Year	total_sales
--2010	43419--start phase
--2011	7075088 --augmentation phase
--2012	5842231--augmentation phase
--2013	16344878 --Peak phase 
--2014	45642 --Decline phases

--But if we do a drill down it chnage as we see 

select  YEAR(order_date) as 'Year' ,
		MONTH(order_date) as 'Month',
		SUM(sales_amount) as total_sales ,
		Count(distinct customer_key) as total_customers
from gold.fact_sales
where Year(order_date) is not null
group by YEAR(order_date),MONTH(order_date)
order by YEAR(order_date),MONTH(order_date) 
--Year	Month	total_sales	total_customers
--2010	12				43419	14
--2011	1				469795	144
--2011	2				466307	144
--2011	3				485165	150
--2011	4				502042	157
--2011	5				561647	174
--2011	6				737793	230
--2011	7				596710	188
--2011	8				614516	193
--2011	9				603047	185
--2011	10				708164	221
--2011	11				660507	208
--2011	12				669395	222
--2012	1				495363	252
--2012	2				506992	260
--2012	3				373478	212
--2012	4				400324	219
--2012	5				358866	207
--2012	6				555142	318
--2012	7				444533	246
--2012	8				523887	294
--2012	9				486149	269
--2012	10				535125	313
--2012	11				537918	324
--2012	12				624454	354
--2013	1				857758	627
--2013	2				771218	1373
--2013	3				1049732	1631
--2013	4				1045860	1564
--2013	5				1284456	1719
--2013	6				1642948	1948
--2013	7				1371595	1796
--2013	8				1545910	1898
--2013	9				1447324	1832
--2013	10				1673261	2073
--2013	11				1780688	2036
--2013	12				1874128	2133
--2014	1				45642	834


--But here we see that the year 2014 it's only have a one mounth wich is unfair to compared so let's compare the mounth number 1 betwwen years
select  YEAR(order_date) as 'Year' ,
		MONTH(order_date) as 'Month',
		SUM(sales_amount) as total_sales ,
		Count(distinct customer_key) as total_customers
from gold.fact_sales
where Year(order_date) is not null and MONTH(order_date) = 1
group by MONTH(order_date),YEAR(order_date)
order by YEAR(order_date),MONTH(order_date) 
--Year	Month	total_sales	total_customers22
--2011	1			469795	144
--2012	1			495363	252
--2013	1			857758	627
--2014	1			45642	834

--now we see that the start of the year 2014 is the best number of client so theproduct is not dead but that mean the quantity is low

/*Group customers into three segments based on their spending behavior:
- VIP: Customers with at least 12 months of history and spending more than €5,000.
- Regular: Customers with at least 12 months of history but spending €5,000 or less.
- New: Customers with a lifespan less than 12 months.
And find the total number of customers by each group

*/





with customers_info as (
select 
	f.customer_key ,
	c.first_name,
	c.last_name,
	datediff(MONTH,min(order_date),max(order_date)) as life_span,
	sum(sales_amount) as total_spending 
from gold.fact_sales f
left join gold.dim_customers c on f.customer_key = c.customer_key
group by f.customer_key, c.first_name,c.last_name
)

-- customer segmetaion
-- *************************************
--select top 100 * ,
--	case when life_span >=12 and total_spending >5000 then 'VIP'
--	     when life_span >=12 and total_spending <=5000 then 'Regular'
--		 else 'New'
--	end as customer_category
--from customers_info
--**************************************
--order by customer_key
-- exemplee of 100 client 
--customer_key	first_name	last_name	life_span	total_spending	customer_category
--1	Jon	Yang	28	8249	VIP
--2	Eugene	Huang	35	6384	VIP
--3	Ruben	Torres	25	8114	VIP
--4	Christy	Zhu	29	8139	VIP
--5	Elizabeth	Johnson	28	8196	VIP
--6	Julio	Ruiz	29	8121	VIP
--7	Janet	Alvarez	28	8119	VIP
--8	Marco	Mehta	26	8211	VIP
--9	Rob	Verhoff	26	8106	VIP
--10	Shannon	Carlson	28	8091	VIP
--11	Jacquelyn	Suarez	28	8088	VIP
--12	Curtis	Lu	27	8133	VIP
--13	Lauren	Walker	7	81	New
--14	Ian	Jenkins	9	114	New
--15	Sydney	Bennett	1	138	New
--16	Chloe	Young	0	2501	New
--17	Wyatt	Hill	0	2332	New
--18	Shannon	Wang	33	6434	VIP
--19	Clarence	Rai	33	6533	VIP
--20	Luke	Lal	11	880	New
--21	Jordan	King	0	2317	New
--22	Destiny	Wilson	0	2372	New
--23	Ethan	Zhang	0	2322	New
--24	Seth	Edwards	11	122	New
--25	Russell	Xie	1	56	New
--26	Alejandro	Beck	33	6577	VIP
--27	Harold	Sai	33	6575	VIP
--28	Jessie	Zhao	33	6591	VIP
--29	Jill	Jimenez	33	6474	VIP
--30	Jimmy	Moreno	34	6565	VIP
--31	Bethany	Yuan	33	6471	VIP
--32	Theresa	Ramos	33	6478	VIP
--33	Denise	Stone	33	6525	VIP
--34	Jaime	Nath	33	6495	VIP
--35	Ebony	Gonzalez	33	6491	VIP
--36	Wendy	Dominguez	33	6451	VIP
--37	Jennifer	Russell	0	2355	New
--38	Chloe	Garcia	0	2374	New
--39	Diana	Hernandez	33	6437	VIP
--40	Marc	Martin	33	6636	VIP
--41	Jesse	Murphy	0	2351	New
--42	Amanda	Carter	0	2381	New
--43	Megan	Sanchez	9	3112	New
--44	Nathan	Simmons	3	48	New
--45	Adam	Flores	33	6515	VIP
--46	Leonard	Nara	6	115	New
--47	Christine	Yuan	33	6616	VIP
--48	Jaclyn	Lu	33	6582	VIP
--49	Jeremy	Powell	34	6498	VIP
--50	Carol	Rai	7	81	New
--51	Alan	Zheng	33	5007	VIP
--52	Daniel	Johnson	1	124	New
--53	Heidi	Lopez	27	8131	VIP
--54	Ana	Price	0	2330	New
--55	Deanna	Munoz	27	8223	VIP
--56	Gilbert	Raje	29	8168	VIP
--57	Michele	Nath	27	8207	VIP
--58	Carl	Andersen	27	8088	VIP
--59	Marc	Diaz	27	8248	VIP
--60	Ashlee	Andersen	1	117	New
--61	Jon	Zhou	27	8153	VIP
--62	Todd	Gao	27	8129	VIP
--63	Noah	Powell	0	2352	New
--64	Angela	Murphy	0	2373	New
--65	Chase	Reed	0	2305	New
--66	Jessica	Henderson	11	202	New
--67	Grace	Butler	4	81	New
--68	Caleb	Carter	5	105	New
--69	Tiffany	Liang	6	113	New
--70	Carolyn	Navarro	26	8104	VIP
--71	Willie	Raji	26	8165	VIP
--72	Linda	Serrano	9	110	New
--73	Casey	Luo	27	8194	VIP
--74	Amy	Ye	5	192	New
--75	Levi	Arun	2	94	New
--76	Felicia	Jimenez	26	8068	VIP
--77	Blake	Anderson	26	8159	VIP
--78	Leah	Ye	26	8169	VIP
--79	Gina	Martin	11	912	New
--80	Donald	Gonzalez	10	58	New
--81	Damien	Chander	26	8204	VIP
--82	Savannah	Baker	2	104	New
--83	Angela	Butler	10	3110	New
--84	Alyssa	Cox	10	3137	New
--85	Lucas	Phillips	10	3078	New
--86	Emily	Johnson	1	129	New
--87	Ryan	Brown	5	153	New
--88	Tamara	Liang	6	200	New
--89	Hunter	Davis	10	3176	New
--90	Abigail	Price	11	3188	New
--91	Trevor	Bryant	27	6703	VIP
--92	Dalton	Perez	12	1186	Regular
--93	Cheryl	Diaz	26	8110	VIP
--94	Aimee	He	26	8180	VIP
--95	Cedric	Ma	9	236	New
--96	Chad	Kumar	26	8158	VIP
--97	Andr+®s	Anand	27	8063	VIP
--98	Edwin	Nara	27	8099	VIP
--99	Mallory	Rubio	8	89	New
--100	Adam	Ross	27	8216	VIP
select  customer_category,count(*) as total_customer from(
select * ,
	case when life_span >=12 and total_spending >5000 then 'VIP'
	     when life_span >=12 and total_spending <=5000 then 'Regular'
		 else 'New'
	end as customer_category
from customers_info
)as cst_seg
group by customer_category
order by total_customer;

--customer_category	total_customer
--VIP					1655
--Regular				2199
--New					14630

-- Top 5 estados por número de vendas em agosto de 2021
-- Tabelas: sales.funnel (pagamentos) e sales.customers (estado do cliente)

select
	'Brasil' as "país",
	cus.state as "estado",
	count(fun.paid_date) as "vendas (#)"
from sales.funnel as fun
left join sales.customers as cus
	on fun.customer_id = cus.customer_id
where fun.paid_date >= '2021-08-01'
	and fun.paid_date < '2021-09-01'
group by cus.state
order by "vendas (#)" desc, cus.state
limit 5;

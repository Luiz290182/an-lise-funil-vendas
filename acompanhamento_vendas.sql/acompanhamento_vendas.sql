-- Acompanhamento mensal de vendas
-- Tabelas: sales.funnel (visitas e pagamentos) e sales.products (preços)
-- Métricas por mês: leads, vendas, receita, conversão e ticket médio
--
-- Notas sobre os dados:
-- * discount é armazenado como valor negativo (ex.: -0.10 = 10% de desconto),
--   por isso o preço final é price * (1 + discount).
-- * Há linhas do funil com discount < -1 (inválido), mas todas em visitas sem
--   pagamento; as vendas pagas não são afetadas e entram normalmente na receita.
-- * 29 vendas pagas têm desconto entre -100% e -50%; foram mantidas.

with
	leads as (
		select
			date_trunc('month', visit_page_date)::date as visit_page_month,
			count(*) as visit_page_count
		from sales.funnel
		group by visit_page_month
	),

	payments as (
		select
			date_trunc('month', fun.paid_date)::date as paid_month,
			count(fun.paid_date) as paid_count,
			sum(pro.price * (1 + fun.discount)) as receita
		from sales.funnel as fun
		left join sales.products as pro
			on fun.product_id = pro.product_id
		where fun.paid_date is not null
		group by paid_month
	)

select
	leads.visit_page_month as "mês",
	leads.visit_page_count as "leads (#)",
	payments.paid_count as "vendas (#)",
	round(payments.receita / 1000, 1) as "receita (k, R$)",
	round(payments.paid_count::numeric / leads.visit_page_count * 100, 1) as "conversão (%)",
	round(payments.receita / payments.paid_count / 1000, 1) as "ticket médio (k, R$)"
from leads
left join payments
	on leads.visit_page_month = payments.paid_month
order by leads.visit_page_month;

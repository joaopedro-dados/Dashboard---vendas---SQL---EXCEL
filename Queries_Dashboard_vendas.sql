--PROJETO 1: DASHBOARD DE VENDAS
--RECEITA, LEADS, CONVERSÃO E TICKET MÉDIO MÊS A MÊS
--mês, leads(#), vendas(#), receita(r$, k), conversão(%), ticket médio(k, r$)

--mês e leads
with 
	leads as(
		select
			date_trunc('month', visit_page_date):: date as visit_page_month,
			count(*) as visit_page_count
		from sales.funnel
		group by visit_page_month
		order by visit_page_month
),

--vendas e receitas 
	payment as(
			select
				date_trunc('month', fun.paid_date)::date as paid_month,
				count(fun.paid_date) as paid_count,
				sum(pro.price * (1 + fun.discount)) as receita
			from sales.funnel as fun
			left join sales.products as pro
				on fun.product_id = pro.product_id
			where fun.paid_date is not null
			group by paid_month
			order by paid_month
)

-- conversão e ticket
select
	leads.visit_page_month as "mês", 
	leads.visit_page_count as "leads (#)",
	payment.paid_count as "vendas(#)",
	(payment.receita/1000) as "receita (k, r$)",
	(payment.paid_count::float/leads.visit_page_count::float) as "conversão(%)",
	(payment.receita/payment.paid_count/1000) as "ticket médio(k, r$)"
	
from leads
left join payment
	on leads.visit_page_month = paid_month








-- parte 2 projeto
-- estados que mais venderam
--pais, estado, vendas(#)

select
	'Brasil' as pais, 
	cus.state,
	count(fun.paid_date) as "vendas(#)"
	
from sales.funnel as fun
left join sales.customers as cus
	on fun.customer_id = cus.customer_id
where paid_date between '01-08-2021' and '31-08-2021'
group by pais, cus.state
order by pais, cus.state desc
limit 5


-- Marcas que mais venderam no mês
-- Colunas: marca, vendas (#)
select
	pro.brand as "marca",
	count(fun.paid_date) as "vendas (#)"
from sales.funnel as fun
left join sales.products as pro
	on fun.product_id= pro.product_id
where paid_date between '01-08-2021' and '31-08-2021'
group by brand
order by "vendas (#)" desc
limit 5



-- Lojas que mais venderam
-- Colunas: loja, vendas (#)
select
	store_name as "loja",
	count(fun.paid_date) as "vendas (#)"
from sales.funnel as fun
left join sales.stores as sto
	on fun.store_id = sto.store_id
where paid_date between '01-08-2021' and '31-08-2021'
group by "loja"
order by "vendas (#)" desc
limit 5



-- Dias da semana com maior número de visitas ao site
-- Colunas:dia_semana, dia da semana, visitas (#)
select
	extract('dow'from visit_page_date)as "dia_semana",
	case 
		when extract('dow'from visit_page_date)= 0 then 'Domingo'
		when extract('dow'from visit_page_date)= 1 then 'Seguna'
		when extract('dow'from visit_page_date)= 2 then 'Terça'
		when extract('dow'from visit_page_date)= 3 then 'Quarta'
		when extract('dow'from visit_page_date)= 4 then 'Quinta'
		when extract('dow'from visit_page_date)= 5 then 'sexta'
		when extract('dow'from visit_page_date)= 6 then 'Sábado'
		else null
		end as "dia da semana",
	count(visit_page_date) as "visitas (#)"
from sales.funnel 
where visit_page_date between '01-08-2021' and '31-08-2021'
group by "dia_semana", "dia da semana"
order by "dia_semana", "dia da semana"






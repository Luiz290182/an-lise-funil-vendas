# Análise de Funil de Vendas (SQL)

Consulta em PostgreSQL que calcula, mês a mês, leads, vendas, receita,
conversão e ticket médio.

> Projeto de estudo, feito a partir de um curso de SQL. Os dados são de um
> banco de exercícios de uma concessionária de veículos, e não de uma empresa real.

## O que a consulta faz

- Conta as visitas (leads) por mês na tabela `sales.funnel`
- Soma a receita das vendas pagas, aplicando o desconto
- Calcula a conversão (vendas / leads) e o ticket médio (receita / vendas)

## Notas sobre os dados

- O desconto é guardado como valor negativo (ex.: -0.10 = 10%), por isso a
  fórmula é `price * (1 + discount)`.
- Existem linhas com desconto menor que -100%, mas todas em visitas sem
  pagamento, então a receita não é afetada.
- 29 vendas pagas têm desconto entre -100% e -50% e foram mantidas.
- Ao levar o resultado para o Excel, os valores foram arredondados com
  `ROUND` no SQL para evitar erro de leitura do separador decimal.

## Resultado

![Gráfico de receita mensal](docs/grafico_receita.png)

## Ferramentas

PostgreSQL, pgAdmin, Excel

## Arquivos
## Parte 2: vendas por estado

Top 5 estados por número de vendas pagas em agosto de 2021
(`sql/top_estados_vendas.sql`).

![Top 5 estados por vendas](docs/grafico_estados.png)
- `sql/acompanhamento_vendas.sql`: consulta final
- `dados/`: planilha com o resultado e o gráfico

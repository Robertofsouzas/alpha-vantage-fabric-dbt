-- Margens fora de [-2, 2] indicam problema de leitura ou moeda.
select * from {{ ref('indicadores_resultado') }}
where margem_bruta not between -2 and 2
   or margem_operacional not between -2 and 2
   or margem_liquida not between -2 and 2
   or margem_ebitda not between -2 and 2

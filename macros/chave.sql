{% macro chave_surrogate(colunas) %}
    convert(varchar(64), hashbytes('SHA2_256', concat_ws('|', {{ colunas | join(', ') }})), 2)
{% endmacro %}
{% macro razao(numerador, denominador) %}
    case when {{ denominador }} is not null and {{ denominador }} <> 0
         then cast({{ numerador }} / {{ denominador }} as decimal(18,6)) end
{% endmacro %}

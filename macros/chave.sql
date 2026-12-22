{% macro chave_surrogate(colunas) %}
    {%- if colunas | length == 1 %}
    convert(varchar(64), hashbytes('SHA2_256', {{ colunas[0] }}), 2)
    {%- else %}
    convert(varchar(64), hashbytes('SHA2_256', concat_ws('|', {{ colunas | join(', ') }})), 2)
    {%- endif %}
{% endmacro %}
{% macro razao(numerador, denominador) %}
    case when {{ denominador }} is not null and {{ denominador }} <> 0
         then try_cast(cast({{ numerador }} as float) / cast({{ denominador }} as float) as decimal(18,6)) end
{% endmacro %}

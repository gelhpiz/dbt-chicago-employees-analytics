{% macro show_tables() %}
    {% set results = run_query("SELECT name FROM sqlite_master WHERE type='table'") %}
    {{ log(results, info=true) }}
{% endmacro %}
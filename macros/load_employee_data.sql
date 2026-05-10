{% macro load_employee_data() %}
    {{ log("Iniciando carga de datos desde Chicago Data Portal...", info=True) }}
    CREATE OR REPLACE TABLE raw_employee_data AS
    SELECT *
    FROM read_csv_auto('https://data.cityofchicago.org/api/views/wrvz-psew/rows.csv')
    LIMIT 10000;
    {{ log("Tabla raw_employee_data creada correctamente.", info=True) }}
{% endmacro %}
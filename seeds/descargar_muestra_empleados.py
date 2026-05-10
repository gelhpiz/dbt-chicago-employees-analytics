import requests

# URL del archivo original
url = "https://data.cityofchicago.org/api/views/xzkq-xp2w/rows.csv"
output_dir = "seeds"
output_file = f"{output_dir}/raw_employee_data.csv"

try:
    print(f"Obteniendo datos desde: {url}")
    # Obtenemos el contenido en modo stream
    with requests.get(url, stream=True) as r:
        r.raise_for_status()

        # Creamos la carpeta 'seeds' si no existe
        import os
        os.makedirs(output_dir, exist_ok=True)

        # Leemos línea por línea y guardamos las primeras 1000 filas
        with open(output_file, "w", encoding="utf-8") as f:
            for i, line in enumerate(r.iter_lines(decode_unicode=True)):
                if i >= 1001:  # Detener después de obtener suficientes filas
                    break
                if line:
                    f.write(line + "\n")

    print(f"\n ¡Muestra creada exitosamente!")
    print(f" Archivo guardado en: {output_file}")
    print("Ahora puedes ejecutar 'dbt seed' y 'dbt run' con tranquilidad.")

except Exception as e:
    print(f" Ocurrió un error: {e}")
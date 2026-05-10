import requests
from pathlib import Path

url = "https://data.cityofchicago.org/api/views/wrvz-psew/rows.csv"
response = requests.get(url, stream=True)
response.raise_for_status()

Path("seeds").mkdir(exist_ok=True)

with open("seeds/raw_employee_data.csv", "w", encoding="utf-8", newline='') as f:
    for i, line in enumerate(response.iter_lines()):
        if i >= 5000:
            break
        f.write(line.decode('utf-8') + '\n')

print("Muestra creada en seeds/raw_employee_data.csv")
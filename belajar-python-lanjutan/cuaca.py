import csv
import json
import urllib.request

URL = "https://api.open-meteo.com/v1/forecast?latitude=-6.2&longitude=106.8&hourly=temperature_2m&forecast_days=1"

print("Mengunduh data cuaca Jakarta dari Open-Meteo...")

try:
    with urllib.request.urlopen(URL, timeout=10) as respons:
        data = json.load(respons)
except Exception as e:
    print("Gagal mengunduh:", e)
    raise SystemExit(1)

jam = data["hourly"]["time"]
suhu = data["hourly"]["temperature_2m"]

with open("cuaca.csv", "w", newline="") as f:
    penulis = csv.writer(f)
    penulis.writerow(["jam", "suhu_c"])
    for j, s in zip(jam, suhu):
        penulis.writerow([j, s])

rata_rata = sum(suhu) / len(suhu)
print(f"Tersimpan {len(jam)} baris ke cuaca.csv")
print(f"Suhu terendah: {min(suhu)} °C")
print(f"Suhu tertinggi: {max(suhu)} °C")
print(f"Suhu rata-rata: {rata_rata:.1f} °C")

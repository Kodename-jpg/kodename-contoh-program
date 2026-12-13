import pandas as pd

data = """tanggal,produk,jumlah,harga
2026-12-01,Kopi,5,15000
2026-12-01,Teh,4,10000
2026-12-02,Gula,3,12000
2026-12-02,Kopi,3,15000
2026-12-03,Teh,6,10000
2026-12-03,Kopi,4,15000
2026-12-04,Gula,5,12000
2026-12-04,Teh,2,10000
2026-12-05,Kopi,2,15000
2026-12-05,Gula,1,12000
"""

with open("penjualan.csv", "w") as f:
    f.write(data)

df = pd.read_csv("penjualan.csv")

print("5 baris pertama:")
print(df.head())

print("\nTotal penjualan per produk:")
df["total"] = df["jumlah"] * df["harga"]
per_produk = df.groupby("produk")["total"].sum()
print(per_produk)

print("\nProduk terlaris:", per_produk.idxmax())
print("Rata-rata harga:", df["harga"].mean())

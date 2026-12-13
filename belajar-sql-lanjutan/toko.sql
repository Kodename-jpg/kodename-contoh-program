PRAGMA foreign_keys = ON;

CREATE TABLE produk (id INTEGER PRIMARY KEY AUTOINCREMENT, nama TEXT, harga INTEGER, stok INTEGER);

CREATE TABLE pelanggan (id INTEGER PRIMARY KEY AUTOINCREMENT, nama TEXT, kota TEXT);

CREATE TABLE pesanan (id INTEGER PRIMARY KEY AUTOINCREMENT, pelanggan_id INTEGER REFERENCES pelanggan(id), tanggal TEXT);

CREATE TABLE detail_pesanan (id INTEGER PRIMARY KEY AUTOINCREMENT,
  pesanan_id INTEGER REFERENCES pesanan(id), produk_id INTEGER REFERENCES produk(id),
  jumlah INTEGER, harga_satuan INTEGER);

INSERT INTO produk (nama, harga, stok) VALUES
  ('Kopi Arabika', 50000, 100), ('Teh Melati', 20000, 80),
  ('Gula Aren', 30000, 60), ('Susu Oat', 25000, 40);

INSERT INTO pelanggan (nama, kota) VALUES
  ('Ani', 'Jakarta'), ('Budi', 'Bandung'),
  ('Citra', 'Jakarta'), ('Dedi', 'Surabaya');

INSERT INTO pesanan (pelanggan_id, tanggal) VALUES
  (1, '2026-11-05'), (2, '2026-11-12'), (1, '2026-12-03'),
  (3, '2026-12-10'), (2, '2026-12-15');

INSERT INTO detail_pesanan (pesanan_id, produk_id, jumlah, harga_satuan) VALUES
  (1, 1, 2, 50000), (1, 3, 1, 30000), (2, 2, 3, 20000),
  (3, 1, 1, 50000), (3, 2, 2, 20000), (4, 3, 4, 30000),
  (5, 1, 3, 50000);

CREATE INDEX idx_pesanan_pelanggan ON pesanan(pelanggan_id);
CREATE INDEX idx_detail_pesanan ON detail_pesanan(pesanan_id);
CREATE INDEX idx_detail_produk ON detail_pesanan(produk_id);

SELECT strftime('%Y-%m', pesanan.tanggal) AS bulan,
       COUNT(DISTINCT pesanan.id) AS jumlah_pesanan,
       SUM(detail_pesanan.jumlah) AS total_item,
       SUM(detail_pesanan.jumlah * detail_pesanan.harga_satuan) AS total_pendapatan
FROM pesanan
INNER JOIN detail_pesanan ON detail_pesanan.pesanan_id = pesanan.id
GROUP BY bulan ORDER BY bulan;

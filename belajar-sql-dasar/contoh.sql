CREATE DATABASE perpustakaan;
USE perpustakaan;

CREATE TABLE buku (
  id INT AUTO_INCREMENT PRIMARY KEY,
  judul VARCHAR(100),
  penulis VARCHAR(100),
  tahun INT
);

INSERT INTO buku (judul, penulis, tahun) VALUES
  ('Laskar Pelangi', 'Andrea Hirata', 2005),
  ('Bumi Manusia', 'Pramoedya Ananta Toer', 1980),
  ('Harry Potter dan Batu Bertuah', 'J.K. Rowling', 1997),
  ('Dune', 'Frank Herbert', 1965);

SELECT * FROM buku;

SELECT * FROM buku WHERE tahun = 2005;

UPDATE buku SET tahun = 1998 WHERE id = 3;

DELETE FROM buku WHERE id = 2;

SELECT * FROM buku;

<?php
$nama = "Briyan Febri";
$umur = 25;
$kota = "Jakarta";
$hobi = ["membaca", "lari", "ngoding"];

echo "<!DOCTYPE html>\n";
echo "<html>\n<head><title>Biodata</title></head>\n<body>\n";
echo "<h1>Biodata</h1>\n";
echo "<p>Nama: " . $nama . "</p>\n";
echo "<p>Umur: " . $umur . " tahun</p>\n";
echo "<p>Kota: " . $kota . "</p>\n";
echo "<h2>Hobi</h2>\n";
echo "<ul>\n";
foreach ($hobi as $item) {
    echo "<li>" . $item . "</li>\n";
}
echo "</ul>\n";
echo "</body>\n</html>\n";

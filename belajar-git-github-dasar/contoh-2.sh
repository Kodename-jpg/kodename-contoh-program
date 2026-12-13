git checkout -b fitur-sapa
printf 'print("Halo, dunia!")\n' > sapa.py
git add sapa.py
git commit -m "Tambah sapa.py di branch fitur-sapa"
git switch main
git merge fitur-sapa

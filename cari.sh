#!/bin/bash
echo "Cari file berdasarkan: "
echo "1. Nama"
echo "2. Ukuran"
echo "3. Isi (konten)"
read -p "Pilih opsi (1/2/3): " choice
case $choice in
1)
read -p "Masukkan nama file: " name
find . -name "*$name*"
;;
2)
read -p "Masukkan ukuran minimum (contoh: 1K, 1M): " size
find . -size +$size
;;
3)
read -p "Masukkan teks yang ingin di cari: " text
grep -r "$text"
;;
*)
echo "Pilihan tidak valid"
;;
esac

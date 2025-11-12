#!/bin/bash

while true; do
  echo -e "Masukkan Nama Produk:"
  read nama_produk

  echo -e "Masukkan Harga Produk:"
  read harga_produk

  echo -e "Masukkan Diskon (%):"
  read diskon

  # perhitungan potongan dan harga terakhir
  potongan=$((harga_produk * diskon / 100))
  harga_akhir=$((harga_produk - potongan))

  echo -e "======= Detail Diskon ======="
  echo "Nama Produk  : $nama_produk"
  echo "Harga Awal   : Rp $harga_produk"
  echo "Diskon       : ${diskon}%"
  echo "Potongan     : Rp $potongan"
  echo "Harga Akhir  : Rp $harga_akhir"

  echo ""
  read -p "Ingin menghitung produk lain? (y/n): " ulang

  if [[ $ulang != "y" && $ulang != "Y" ]]; then
    echo "Terima kasih!"
    break
  fi

  echo ""
done

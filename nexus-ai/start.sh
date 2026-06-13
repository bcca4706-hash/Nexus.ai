#!/bin/bash
# NEXUS AI — Termux Kurulum & Çalıştırma Rehberi

echo "╔══════════════════════════════════════╗"
echo "║     NEXUS AI — Termux Kurulum        ║"
echo "╚══════════════════════════════════════╝"
echo ""

# Adım 1: Termux paketleri güncelle
echo "[1/4] Paketler güncelleniyor..."
pkg update -y && pkg upgrade -y

# Adım 2: Python kur (web sunucusu için)
echo "[2/4] Python kuruluyor..."
pkg install python -y

# Adım 3: Dosya yapısını kontrol et
echo "[3/4] Dosya yapısı kontrol ediliyor..."
if [ ! -f "index.html" ]; then
    echo "HATA: index.html bulunamadı!"
    echo "Bu scripti nexus-ai/ klasörünün içinde çalıştır."
    exit 1
fi

# Adım 4: Sunucuyu başlat
echo "[4/4] Web sunucusu başlatılıyor..."
echo ""
echo "✓ NEXUS AI hazır!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Tarayıcında aç: http://localhost:8080"
echo "Durdurmak için: CTRL+C"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
python3 -m http.server 8080

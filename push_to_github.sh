#!/usr/bin/env bash
set -e

echo "=== Day Device Tree SM-G887N (a8sqlte) len GitHub ==="

if ! command -v git >/dev/null 2>&1; then
  echo "Dang cai dat git, unzip, lz4, tar..."
  pkg update -y && pkg install -y git unzip lz4 tar
fi

mkdir -p stock
if [ ! -f stock/recovery.img ]; then
  DL_DIR="$HOME/storage/downloads"
  if [ -f "$DL_DIR/recovery.img" ]; then
    echo "Tim thay recovery.img trong Download, dang chep vao stock/..."
    cp "$DL_DIR/recovery.img" stock/recovery.img
  else
    AP_TAR=$(ls "$DL_DIR"/AP_*.tar.md5 2>/dev/null | head -n 1 || true)
    if [ -n "$AP_TAR" ]; then
      echo "Dang giai nen recovery.img tu $AP_TAR..."
      tar -xf "$AP_TAR" recovery.img.lz4
      lz4 -d -f recovery.img.lz4 stock/recovery.img
      rm -f recovery.img.lz4
    else
      echo "Luu y: Khong tim thay stock/recovery.img hay AP_*.tar.md5 trong Download."
      echo "Ban van co the day len truoc roi nhap link recovery.img khi chay GitHub Actions."
    fi
  fi
fi

read -r -p "GitHub Username [kgame123a-cmyk]: " GH_USER
GH_USER=${GH_USER:-kgame123a-cmyk}

read -r -p "Ten Repo GitHub [twrp-sm-g887n]: " GH_REPO
GH_REPO=${GH_REPO:-twrp-sm-g887n}

read -r -s -p "Dan Personal Access Token (ghp_...) roi nhan Enter: " GH_TOKEN
echo ""

if [ -z "$GH_TOKEN" ]; then
  echo "Loi: Chua nhap Token GitHub!"
  exit 1
fi

git config --global user.name "$GH_USER"
git config --global user.email "${GH_USER}@users.noreply.github.com"

git init
git add .
git commit -m "Update SM-G887N (a8sqlte) TWRP tree" || echo "Khong co thay doi moi can commit, tiep tuc push..."
git branch -M main

REMOTE_URL="https://${GH_USER}:${GH_TOKEN}@github.com/${GH_USER}/${GH_REPO}.git"
git remote set-url origin "$REMOTE_URL" 2>/dev/null || git remote add origin "$REMOTE_URL"
git push -u -f origin main

# Xoa token khoi remote URL sau khi push de bao mat
git remote set-url origin "https://github.com/${GH_USER}/${GH_REPO}.git"
echo "=== XONG! Hay mo GitHub -> tab Actions -> Run workflow ==="

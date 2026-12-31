#!/usr/bin/env bash
# Surenka LitAltGrNect diegimo paketą Linux'e: DLL'ai — Microsoft kbdutool
# (iš MSKLC 1.4) per wine, MSI — wixl (msitools). Rezultatas: dist/litaltgr.zip
#   apt install wine64 msitools wixl
#   ./build.sh [versija]
set -euo pipefail
cd "$(dirname "$0")"
VER="${1:-2.0}"
MSKLC_URL=https://download.microsoft.com/download/6/f/5/6f5ce43a-e892-4fd1-b9a6-1a0cbb64e6e2/MSKLC.exe
T=.tools; mkdir -p "$T" build dist
export WINEPREFIX="$PWD/$T/wine" WINEDEBUG=-all XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp}"
if [ ! -f "$T/msklc/bin/i386/kbdutool.exe" ]; then
  curl -fsSL -o "$T/MSKLC.exe" "$MSKLC_URL"
  (cd "$T" && 7z x -y MSKLC.exe >/dev/null && msiextract -C msklc MSKLC/MSKLC.msi >/dev/null)
fi
KBD="$PWD/$T/msklc/bin/i386/kbdutool.exe"
# -x i386, -m amd64, -o wow64 (32 bitų programoms 64 bitų Windows)
for a in x:i386 m:amd64 o:wow64; do
  d="build/${a#*:}"; mkdir -p "$d"; cp LitAltGr.klc "$d/"
  (cd "$d" && wine "$KBD" -u -"${a%%:*}" LitAltGr.klc | grep -q 'completed successfully') || { echo "kbdutool ${a#*:} nepavyko"; exit 1; }
  rm "$d/LitAltGr.klc"
done
rm -rf build/pkg; mkdir -p build/pkg
for a in x64 x86; do
  wixl -a "$a" -D Version="$VER" -o "build/pkg/LitAltGrNect-$VER-$a.msi" "installer/litaltgr-$a.wxs"
done
cp installer/ijungti.cmd build/pkg/
rm -f dist/litaltgr.zip; python3 -m zipfile -c dist/litaltgr.zip build/pkg/*
ls -la dist/litaltgr.zip

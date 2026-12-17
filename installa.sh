#!/bin/bash
# Instal·la o actualitza «Aprèn comandos Linux» en un servidor amb Docker.
# Instala o actualiza «Aprèn comandos Linux» en un servidor con Docker.
#
#   sudo bash installa.sh                 → només accessible des del mateix servidor (127.0.0.1)
#                                           y, si hay Tailscale, publicada dentro de tu red Tailscale
#   sudo ESCOLTA=0.0.0.0 bash installa.sh → accessible des de tota la xarxa local / toda la red local
#   sudo PORT=8080 bash installa.sh       → tria el port / elige el puerto
#   sudo TAILSCALE=no bash installa.sh    → no fa servir Tailscale / no usa Tailscale
#
# Es pot repetir tantes vegades com calgui: la segona vegada només actualitza la web.
set -euo pipefail
ORIG="$(cd "$(dirname "$0")" && pwd)"
DEST=${DEST:-/srv/contenidors/comandos}
NOTA="$DEST/port.txt"
ESCOLTA=${ESCOLTA:-127.0.0.1}

[ "$(id -u)" -eq 0 ] || { echo "Executa-ho amb sudo / Ejecútalo con sudo: sudo bash $0"; exit 1; }
command -v docker >/dev/null || { echo "No trobo Docker / No encuentro Docker: https://docs.docker.com/engine/install/"; exit 1; }
command -v rsync >/dev/null || { echo "Falta rsync: sudo apt install rsync"; exit 1; }

mkdir -p "$DEST/web"
rsync -a --delete "$ORIG/web/" "$DEST/web/"
cp "$ORIG/nginx.conf" "$DEST/nginx.conf"

# Port local: el que ja tenia, el de PORT=…, o el primer lliure a partir del 8110
if [ -n "${PORT:-}" ]; then echo "$PORT" > "$NOTA"
elif [ -f "$NOTA" ]; then PORT=$(cat "$NOTA")
else PORT=8110; while ss -ltn | awk '{print $4}' | grep -q ":$PORT\$"; do PORT=$((PORT+1)); done; echo "$PORT" > "$NOTA"; fi
sed -e "s/ESCOLTA/$ESCOLTA/" -e "s/PORT/$PORT/" "$ORIG/compose.yaml" > "$DEST/compose.yaml"
cd "$DEST"
docker compose up -d
docker compose restart comandos >/dev/null

echo
echo "Fet / Listo:  http://$ESCOLTA:$PORT"
[ "$ESCOLTA" = "0.0.0.0" ] && echo "(des d'altres equips / desde otros equipos: http://IP-DEL-SERVIDOR:$PORT)"

# Opcional: publicar-la dins de Tailscale (només els teus dispositius), amb HTTPS
if [ "${TAILSCALE:-si}" != "no" ] && command -v tailscale >/dev/null && tailscale status >/dev/null 2>&1; then
  HTTPS_NOTA="$DEST/https.txt"
  if [ -f "$HTTPS_NOTA" ]; then HP=$(cat "$HTTPS_NOTA"); else
    HP=8092; while tailscale serve status 2>/dev/null | grep -q ":$HP "; do HP=$((HP+1)); done
    echo "$HP" > "$HTTPS_NOTA"
  fi
  tailscale serve --bg --https="$HP" "http://127.0.0.1:$PORT" >/dev/null
  DOM=$(tailscale status --json | python3 -c 'import json,sys;print(json.load(sys.stdin)["Self"]["DNSName"].rstrip("."))')
  echo "Tailscale:  https://$DOM:$HP  (només els teus dispositius / solo tus dispositivos)"
fi

#!/usr/bin/env bash
set -euo pipefail

log(){ echo "[BACKUP] $1"; }

SRC="/opt/webapp/html"
DEST="/var/backups/webapp"
TS=$(date +"%Y-%m-%d_%H-%M")
FILE="backup_web_${TS}.tar.gz"

prepare() {
    log "Creando directorio de backups si no existe..."
    sudo mkdir -p "$DEST"
}

compress() {
    log "Comprimiendo contenido de $SRC..."
    sudo tar -czf "/tmp/$FILE" "$SRC"
}

move_local() {
    log "Moviendo backup a $DEST..."
    sudo mv "/tmp/$FILE" "$DEST/"
}

simulate_remote() {
    log "Simulando copia remota con scp..."
    scp "$DEST/$FILE" user@localhost:/tmp/ || log "Aviso: host remoto no disponible (prueba teórica OK)"
}

prepare
compress
move_local
simulate_remote

log "Backup finalizado."


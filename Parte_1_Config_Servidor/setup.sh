#!/usr/bin/env bash
set -euo pipefail

log(){ echo "[SETUP] $1"; }

install_packages() {
    log "Actualizando paquetes e instalando dependencias..."
    sudo apt update -y
    sudo apt install -y git curl ufw docker.io docker-compose-plugin
}

prepare_directories() {
    log "Creando estructura requerida..."
    sudo mkdir -p /opt/webapp/html
}

copy_compose() {
    log "Copiando docker-compose.yml a /opt/webapp..."
    sudo mkdir -p /opt/webapp
    sudo cp docker-compose.yml /opt/webapp/docker-compose.yml
}

create_index() {
    log "Generando index.html..."
    sudo tee /opt/webapp/html/index.html >/dev/null <<EOF
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Servidor Seguro</title>
</head>
<body>
  <h1>Servidor Seguro propiedad de Maximiliano Urzua - Acceso Restringido</h1>
</body>
</html>
EOF
}

create_user() {
    log "Creando usuario sysadmin (si no existe)..."
    if ! id sysadmin &>/dev/null; then
        sudo useradd -m -s /bin/bash sysadmin
    fi
    sudo usermod -aG docker sysadmin
}

install_packages
prepare_directories
copy_compose
create_index
create_user

log "Setup completado correctamente."


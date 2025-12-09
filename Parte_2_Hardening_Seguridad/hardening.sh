#!/usr/bin/env bash
set -euo pipefail

log(){ echo "[HARDEN] $1"; }

configure_firewall() {
    log "Reconfigurando firewall UFW..."
    sudo ufw --force reset
    sudo ufw default deny incoming
    sudo ufw default allow outgoing
    sudo ufw allow 22/tcp
    sudo ufw allow 8080/tcp
    sudo ufw --force enable
}

secure_ssh() {
    log "Endureciendo configuración SSH..."
    sudo sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
    sudo sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
    sudo systemctl restart sshd || sudo systemctl restart ssh
}

tighten_permissions() {
    log "Aplicando permisos mínimos a archivos críticos..."
    [ -f /opt/webapp/docker-compose.yml ] && sudo chmod 600 /opt/webapp/docker-compose.yml
    [ -d /opt/webapp/html ] && sudo chmod 700 /opt/webapp/html
}

configure_firewall
secure_ssh
tighten_permissions

log "Hardening completado."


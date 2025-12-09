#!/usr/bin/env bash
set -euo pipefail

ok(){ echo "[OK] $1"; }
fail(){ echo "[FAIL] $1"; }

check_docker_service() {
    if systemctl is-active --quiet docker; then
        ok "Servicio docker activo."
    else
        fail "Servicio docker NO está activo."
    fi
}

check_container() {
    if docker ps --format '{{.Names}}' | grep -qx "web_seguro"; then
        ok "Contenedor web_seguro en ejecución."
    else
        fail "Contenedor web_seguro no se está ejecutando."
    fi
}

check_firewall() {
    if sudo ufw status | grep -q "8080/tcp"; then
        ok "UFW permite el puerto 8080/tcp."
    else
        fail "UFW NO permite el puerto 8080/tcp."
    fi
}

check_web_content() {
    if curl -s http://localhost:8080 | grep -q "Maximiliano Urzua"; then
        ok "La página web contiene el mensaje esperado."
    else
        fail "La página web NO contiene el mensaje esperado."
    fi
}

check_docker_service
check_container
check_firewall
check_web_content


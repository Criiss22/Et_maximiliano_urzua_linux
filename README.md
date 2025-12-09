# Examen Transversal Programación en Linux — Maximiliano Urzua

Este repositorio contiene una segunda versión de la solución al examen, con scripts
diferentes a la primera implementación.

## Estructura

- Parte_1_Config_Servidor/
  - setup.sh
  - docker-compose.yml
- Parte_2_Hardening_Seguridad/
  - hardening.sh
- Parte_3_Backup_Restore/
  - backup_web.sh
- Parte_4_Script_Verificacion/
  - verificacion.sh

## Orden de ejecución recomendado

1. Configuración inicial y despliegue:
   ```bash
   cd Parte_1_Config_Servidor
   sudo ./setup.sh
   cd /opt/webapp
   sudo docker compose up -d


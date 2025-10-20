#!/bin/bash
# auditoria_basica.sh - Script de auditoría simple

# 1. Crear nombre del archivo de salida
fecha=$(date +"%Y-%m-%d_%H-%M-%S")
informe="auditoria_$fecha.txt"

echo "===================================" >> $informe
echo "     AUDITORÍA BÁSICA DEL SISTEMA  " >> $informe
echo "===================================" >> $informe
echo "Fecha: $(date)" >> $informe
echo "" >> $informe

# 2. Información del sistema
echo "---- INFORMACIÓN DEL SISTEMA ----" >> $informe
echo "Hostname: $(hostname)" >> $informe
echo "Sistema operativo:" >> $informe
cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"' >> $informe
echo "Versión del kernel: $(uname -r)" >> $informe
echo "Tiempo activo: $(uptime -p)" >> $informe
echo "" >> $informe

# 3. Usuarios con privilegios de root
echo "---- USUARIOS CON UID 0 (ROOT) ----" >> $informe
awk -F: '($3 == 0) {print $1}' /etc/passwd >> $informe
echo "" >> $informe

# 4. Puertos abiertos
echo "---- PUERTOS ABIERTOS ----" >> $informe
sudo ss -tuln | grep LISTEN >> $informe
echo "" >> $informe

# 5. Actualizaciones disponibles
echo "---- ACTUALIZACIONES DISPONIBLES ----" >> $informe
if command -v apt >/dev/null 2>&1; then
    sudo apt update -qq > /dev/null
    apt list --upgradable 2>/dev/null | grep -v "Listing..." >> $informe
else
    echo "El sistema no usa APT." >> $informe
fi
echo "" >> $informe

# 6. Final
echo "---- FIN DEL INFORME ----" >> $informe
echo "Informe guardado en: $informe"


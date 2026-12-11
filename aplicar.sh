#!/bin/sh
# Aplica los ajustes de este repositorio. Ejecutar con tu usuario, SIN sudo:
# el script pide la contraseña solo para los archivos del sistema.
# Si un archivo del sistema es distinto, guarda el anterior como ARCHIVO.anterior
set -eu
[ "$(id -u)" != 0 ] || { echo "Ejecútalo sin sudo"; exit 1; }
cd "$(dirname "$0")"
. ./ajustes.sh
for a in $GNOME; do
    dconf load "${a#*=}" < "gnome/${a%%=*}.dconf"
    echo "aplicado: ${a%%=*}"
done
for f in $SISTEMA; do
    [ -f "sistema$f" ] || continue
    if cmp -s "sistema$f" "$f"; then echo "sin cambios: $f"; continue; fi
    if [ -e "$f" ]; then sudo cp -a "$f" "$f.anterior"; fi
    sudo install -D -m644 "sistema$f" "$f"
    echo "instalado: $f"
done
echo "Listo. Reinicia la Mac para aplicar los archivos del sistema."

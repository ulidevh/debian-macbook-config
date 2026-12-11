#!/bin/sh
# Copia los ajustes actuales de la Mac a este repositorio. No necesita sudo.
set -eu
cd "$(dirname "$0")"
. ./ajustes.sh
for a in $GNOME; do
    dconf dump "${a#*=}" > "gnome/${a%%=*}.dconf"
    echo "guardado: gnome/${a%%=*}.dconf"
done
for f in $SISTEMA; do
    [ -r "$f" ] || { echo "no existe, se omite: $f"; continue; }
    mkdir -p "sistema$(dirname "$f")"
    cat "$f" > "sistema$f"
    echo "guardado: $f"
done
echo "Revisa los cambios con: git diff"

# Lista de lo que se guarda y se aplica. La usan guardar.sh y aplicar.sh.
# GNOME: nombre del archivo en gnome/ = ruta de dconf
GNOME="
trackpad=/org/gnome/desktop/peripherals/touchpad/
teclado=/org/gnome/desktop/input-sources/
"
# Sistema: archivos que se copian con la misma ruta dentro de sistema/
SISTEMA="
/etc/libinput/local-overrides.quirks
/etc/default/keyboard
/etc/modprobe.d/cfg80211.conf
"

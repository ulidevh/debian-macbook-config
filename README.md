# Configuración de Debian en mi MacBook Pro 2017

Ajustes personales de Debian 13 + GNOME 48 en un MacBookPro14,2, para recuperarlos tras reinstalar.

La Touch Bar, la suspensión y la guía de instalación de Debian están en
[touchbar-macbook](https://github.com/ulidevh/touchbar-macbook). Instala eso primero.

## Aplicar en una instalación nueva

```
sudo apt install git dconf-cli
git clone https://github.com/ulidevh/debian-macbook-config.git
cd debian-macbook-config
./aplicar.sh
```

Se ejecuta con tu usuario, sin `sudo`. Al terminar, reinicia.

## Guardar cambios nuevos

```
./guardar.sh
git diff
git commit -am "Describe el cambio"
git push
```

Para incluir otro ajuste, agrégalo a la lista de `ajustes.sh`, ejecuta `./guardar.sh` y usa
`git add -A` antes del commit. No agregues archivos con contraseñas, como las redes Wi-Fi de
`/etc/NetworkManager/system-connections/`.

## Qué incluye

| Ajuste | Archivo | Para qué |
| --- | --- | --- |
| Trackpad | `gnome/trackpad.dconf` | Velocidad del puntero y sin clic al tocar: hay que presionar |
| Idioma del teclado en GNOME | `gnome/teclado.dconf` | Inglés de EE. UU. |
| Teclado del sistema | `sistema/etc/default/keyboard` | Inglés de EE. UU. |
| Teclado interno | `sistema/etc/libinput/local-overrides.quirks` | Que el trackpad se apague al escribir |
| País del Wi-Fi | `sistema/etc/modprobe.d/cfg80211.conf` | México (MX) |

### El cursor saltaba al escribir

La palma rozaba el trackpad, contaba como clic y movía el cursor del texto. Se desactivó el clic al
tocar. Además, el driver `applespi` informa el teclado con fabricante `0000` y la regla de
`libinput` espera `05ac`, así que no lo reconoce como interno. El archivo
`local-overrides.quirks` agrega esa marca.

## Ajustes que se hacen a mano

En `/etc/default/grub`, seguido de `sudo update-grub`:

```
GRUB_CMDLINE_LINUX_DEFAULT="quiet pcie_port_pm=off mem_sleep_default=s2idle"
```

`GRUB_DEFAULT` apunta al kernel 7.2.12 porque el Wi-Fi falla con 7.3.4. No se guarda aquí: contiene
el identificador del disco, que cambia al reinstalar.

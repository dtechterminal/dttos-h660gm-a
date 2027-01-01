# DASAN H660GM-A

Our firmware (the Cortex web UI and services) on the DASAN H660GM-A, a fibre
box with the same EcoNet EN7528 chip as the Nokia G-2425G. OpenWrt supports
the board itself; `device/` is what this repository
adds. **Tested on a router: it works** (v2027.1.1).

## Which image

| | Airtel unit | Retail ("generic") unit |
|---|---|---|
| Part number | DPW-G-P-66GMAZ-A3 (some units have no label) | DPW:G-P-660GMAY-G0, -G3 |
| Flash | 256 MB | 128 MB |
| Front and buttons | WPS light, green LAN lights | USB light, WLAN button, green and amber LAN lights |
| Image | `...dasan_h660gm-a-airtel-...` | `...dasan_h660gm-a-generic-...` |

Do not mix them up: the WiFi calibration and the end of the flash are in
different places.

## What works, what does not

| | |
|---|---|
| 4 LAN ports, WiFi 2.4 and 5 GHz, USB, buttons, LEDs | OpenWrt's own support |
| Cortex UI, setup page, VPN, ad blocking, SQM, multi-WAN, NAS, speed test | in the image |
| Internet | through a LAN port (a modem or ONT cabled to it), WiFi or USB |
| Fibre (GPON) | **no**: the optics are an EN7571, not the G-2425G's UX3320, so our driver is left out. openwrt/openwrt#24577 has a driver reported working on this board |
| Phone port, SIP, TR-069 | **no**: the phone chip is not mapped here, and our phone service needs it |
| Hardware NAT | off: it has not been tried on this board, and no hardware watchdog is set up here to recover it. Software offload is on |
| Slot trial with automatic return | **no**: that is the Nokia boot record. See "Back to the vendor firmware" |
| Updates from the UI | from this repository's releases; the updater looks only for this board's image |

## Build

    ./build.sh

One build makes both images, in `dist/`. See the README.

## Install (from the vendor firmware)

OpenWrt's instructions (openwrt/openwrt#21326):

1. Save the vendor's settings and, if you can, a copy of the flash first.
2. Log in to the vendor web page with the unit's superuser credentials
   (not recorded here — see the label or your own notes).
3. Rename the `-tclinux.trx` for your unit to `G_ONU_openwrt.bin`.
4. Upload it under Maintenance > Firmware Upgrade.
5. Open `https://192.168.1.254/` (up to v2027.1.1: 192.168.1.1; an update keeps
   the address) and set a password straight away: until then
   anyone on the LAN can log in as root.

Have a serial console (115200 8N1) at hand for the first try. A router that
already runs an older OpenWrt without UBI needs the `.trx` too, not the
sysupgrade image.

## Back to the vendor firmware

The vendor firmware stays in the second slot. Over SSH:

    en75_chboot factory && reboot

If OpenWrt does not start, the way back is the bootloader's `bootflag`
command on the serial console.

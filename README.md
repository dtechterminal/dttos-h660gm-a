# DTTOS for the DASAN H660GM-A

Firmware with the Cortex web UI for the DASAN H660GM-A (EcoNet EN7528),
Airtel and retail units. **Tested on a router: it works.** Fibre and the phone
port do not work.

- Download: the [latest release](https://github.com/dtechterminal/dttos-h660gm-a/releases/latest)
- [What works, how to install, going back to the vendor firmware](notes/h660gm-a.md)
- Build it on a PC: `./build.sh`

## How this repository works

Almost everything is in the parent,
[DTTOS-wrt-main](https://github.com/dtechterminal/DTTOS-wrt-main): the OpenWrt
base and patches, the packages, the web UI version and the build itself. This
repository holds only what is different on this router:

| | |
|---|---|
| `device/device.sh` | its name, its images, the packages it must not have |
| `device/diffconfig` | build settings on top of the shared ones |
| `device/files.drop` | shared files that do not fit it |
| `device/files/` | its own files |
| `device/release.md` | the text at the top of every release |
| `parent.lock` | the parent commit the last release was built from |

A change to the parent or to `device/` builds and publishes a new pre-release
by itself. Do not edit `parent.lock` by hand.

DTTOS is based on OpenWrt. OpenWrt is a registered trademark of Software
Freedom Conservancy. DTTOS is not affiliated with or endorsed by OpenWrt,
Software Freedom Conservancy or DASAN.

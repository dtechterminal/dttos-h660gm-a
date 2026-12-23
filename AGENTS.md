# Working on the DASAN H660GM-A

- This repository holds only what is different on this router (see
  `README.md`). A change that suits every router goes into the parent,
  DTTOS-wrt-main, whose `AGENTS.md` has the rules.
- Merging a change to `device/` into `main` publishes a pre-release.
- Nothing here has run on a real router. Keep saying so until it has.
- The fibre driver is for the Nokia's laser chip: never let it into this image
  (`DROP_PACKAGES` in `device/device.sh`; the build checks it).
- No passwords, serial numbers, MAC or WAN addresses in git.

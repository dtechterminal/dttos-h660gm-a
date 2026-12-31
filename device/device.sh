# DASAN H660GM-A (EcoNet EN7528, like the G-2425G): what the parent's
# ci/build.sh needs to know to build our image for it. Sourced by bash.
# Hardware, what works and how to install: notes/h660gm-a.md.

DEVICE=dasan_h660gm-a
# the name in the release title (build-child.yml reads this line)
PRODUCT="DASAN H660GM-A"

# The profiles of openwrt target/linux/econet/image/en7528.mk that one build
# makes images for: the ISP and the retail unit differ only in flash size,
# LEDs, buttons and the order of the LAN sockets, all in the device tree.
# The first one is selected in the diffconfig here.
PROFILES="dasan_h660gm-a-airtel dasan_h660gm-a-generic"

# Packages of the G-2425G config left out here:
# - the fibre: this board's optics are an EN7571, not the G-2425G's UX3320,
#   so our laser driver must never be on it;
# - the phone port and everything on top of it (Asterisk, TR-069): the
#   drivers need device-tree nodes and a SLIC nobody has mapped here;
# - passthrough: needs fibre and voice, neither of which works here.
DROP_PACKAGES='(kmod-)?g2425g-(gpon|omci|onu|optics|pon|sif|fxs|voice|cwmp|ims|dxs|passthrough)[a-z0-9-]*|(kmod-)?en75xx-[a-z0-9-]+|asterisk[a-z0-9-]*|easycwmp|lib(opencore-amr|vo-amr)[a-z]*'

# The .trx: kernel in its own partition, UBI behind it. The vendor's
# installer writes the file linearly, so it must fit the slot
# (DTS: tclinux_kernel, tclinux).
TRX_UBI_AT=$((0x400000))
TRX_MAX=$((0x2000000))

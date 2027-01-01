CONFFILES:${PN}:remove = "${sysconfdir}/motd"

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SRC_URI:append:schneios = " file://50-schneios-console.sh"

do_install:append:schneios() {
    install -Dm 0644 "${UNPACKDIR}/50-schneios-console.sh" \
        "${D}${sysconfdir}/profile.d/50-schneios-console.sh"
}

do_install:append() {
    rm -f ${D}${sysconfdir}/motd
}

# Only the SD-card boards mount /dev/mmcblk0p1 at /boot.
FILESEXTRAPATHS:prepend:rpi4-schneios := "${THISDIR}/files:"
FILESEXTRAPATHS:prepend:zynq-generic-schneios := "${THISDIR}/files:"

# Add a mount point for a shared data partition
dirs755 += "/data"

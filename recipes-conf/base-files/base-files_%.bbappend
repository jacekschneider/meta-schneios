CONFFILES:${PN}:remove = "${sysconfdir}/motd"

do_install:append() {
    rm -f ${D}${sysconfdir}/motd
}

# Only the SD-card boards mount /dev/mmcblk0p1 at /boot.
FILESEXTRAPATHS:prepend:rpi4-schneios := "${THISDIR}/files:"
FILESEXTRAPATHS:prepend:zynq-generic-schneios := "${THISDIR}/files:"

# Add a mount point for a shared data partition
dirs755 += "/data"

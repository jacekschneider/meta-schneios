SUMMARY = "SchneiOS Image"
LICENSE = "MIT"

IMAGE_FEATURES += " splash ssh-server-openssh package-management"
IMAGE_FEATURES += " allow-empty-password empty-root-password allow-root-login"

# system config
IMAGE_INSTALL:append = " motd"
IMAGE_INSTALL:append = " modules-conf"
IMAGE_INSTALL:append = " os-release"

# Refresh the image date even when the rootfs and motd package are cached.
# A fixed release date is already installed by motd and allows image reuse.
SCHNEIOS_BUILD_DATE ?= ""
python () {
    if not d.getVar("SCHNEIOS_BUILD_DATE"):
        d.setVarFlag("do_image", "nostamp", "1")
        d.prependVar("IMAGE_PREPROCESS_COMMAND", "schneios_stamp_motd ")
}

schneios_stamp_motd() {
    build_date=$(date -u +%Y%m%d)
    sed -i -e '/^Build Date:/d' \
        -e "/^Machine:/i Build Date:       $build_date" \
        "${IMAGE_ROOTFS}${sysconfdir}/motd"
}

# application
IMAGE_INSTALL:append = " nano"

# debugging
IMAGE_INSTALL:append = " i2c-tools"
IMAGE_INSTALL:append = " gdbserver"
IMAGE_INSTALL:append = " dtc"

# networking
IMAGE_INSTALL:append = " tcpdump iputils static-ipv4"

##kgdb
IMAGE_INSTALL:append = " kdmx"

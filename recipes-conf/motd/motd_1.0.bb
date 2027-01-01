SUMMARY = "SchneiOS login banner and build information"
LICENSE = "CLOSED"

SRC_URI = "file://motd"
S = "${UNPACKDIR}"
PACKAGE_ARCH = "${MACHINE_ARCH}"

# Release builds can supply a fixed YYYYMMDD value in their configuration.
SCHNEIOS_BUILD_DATE ?= ""

do_configure[noexec] = "1"
do_compile[noexec] = "1"

do_install() {
    install -Dm 0644 "${S}/motd" "${D}${sysconfdir}/motd"
    {
        echo ""
        echo "-----------------------------------------"
        echo " Build Information"
        echo "-----------------------------------------"
        if [ -n "${SCHNEIOS_BUILD_DATE}" ]; then
            echo "Build Date:       ${SCHNEIOS_BUILD_DATE}"
        fi
        echo "Machine:          ${MACHINE}"
        echo "Distro:           ${DISTRO_NAME} ${DISTRO_VERSION}"
        echo "-----------------------------------------"
    } >> "${D}${sysconfdir}/motd"
}

CONFFILES:${PN} += "${sysconfdir}/motd"

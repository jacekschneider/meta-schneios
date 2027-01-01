SUMMARY = "SchneiOS login banner and build information"
LICENSE = "CLOSED"

SRC_URI = "file://motd"
S = "${UNPACKDIR}"
PACKAGE_ARCH = "${MACHINE_ARCH}"

# Refresh the banner each build without hashing the changing clock value.
# A literal release date remains part of the signature and can be cached.
SCHNEIOS_BUILD_DATE[vardepsexclude] += "DATE"
python () {
    if d.getVar("SCHNEIOS_BUILD_DATE", False) == "${DATE}":
        d.setVarFlag("do_install", "nostamp", "1")
}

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

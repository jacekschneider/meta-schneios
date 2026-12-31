FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:${THISDIR}/../../../../embeddedsw:"

SKIP_MSG:zynq = ""
AS:zynq = "${CC}"

SRC_URI:append:zynq = " file://te-hooks file://zynqberry-schneios-0.0.4.xsa"

S = "${UNPACKDIR}"

# The generic Zynq makefile uses the zc702 directory for board inputs.
# Replace its reference-board initialization with the project's hardware export.
python schneios_install_ps7_init() {
    import os
    import zipfile

    board = os.path.join(d.getVar("S"), "lib/sw_apps/zynq_fsbl/misc/zc702")
    archive = os.path.join(d.getVar("UNPACKDIR"), "zynqberry-schneios-0.0.4.xsa")
    with zipfile.ZipFile(archive) as xsa:
        dest = os.path.join(board, "ps7_init.c")
        with open(dest + ".tmp", "wb") as output:
            output.write(xsa.read("ps7_init.c"))
        os.replace(dest + ".tmp", dest)
}

do_configure[prefuncs] += "${@'schneios_install_ps7_init' if 'zynq' in d.getVar('OVERRIDES').split(':') else ''}"

do_configure:append:zynq() {
    src="${S}/lib/sw_apps/zynq_fsbl/src"
    install -m 0644 "${UNPACKDIR}"/te-hooks/* "$src/"
}

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SRC_URI:append:schneios:qemuarm64 = " file://weston-root-login"
RDEPENDS:${PN}:append:schneios:qemuarm64 = " shadow-base"

# The qemuarm64 virtio GPU has no VirGL. Avoid emulating a GL renderer
# and repainting the full desktop for fades.
do_install:append:schneios:qemuarm64() {
    config="${D}${sysconfdir}/xdg/weston/weston.ini"
    sed -i '/^\[core\]$/a renderer=pixman' "$config"
    cat >> "$config" <<'EOF'

[shell]
startup-animation=none
close-animation=none

[launcher]
icon=${datadir}/weston/terminal.png
path=${bindir}/weston-terminal --shell=${libexecdir}/weston-root-login
displayname=Terminal
EOF

    install -Dm 0755 "${S}/weston-root-login" "${D}${libexecdir}/weston-root-login"

    # Weston uses Type=notify. Delay the local login prompt until it is
    # ready, but still allow a console if the compositor fails to start.
    install -d "${D}${systemd_system_unitdir}/weston.service.d"
    printf '[Unit]\nBefore=getty@tty1.service\n' \
        > "${D}${systemd_system_unitdir}/weston.service.d/boot-console.conf"
}

FILES:${PN}:append:schneios:qemuarm64 = " \
    ${systemd_system_unitdir}/weston.service.d/boot-console.conf \
    ${libexecdir}/weston-root-login \
"

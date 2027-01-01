# The qemuarm64 virtio GPU has no VirGL. Avoid emulating a GL renderer
# and repainting the full desktop for fades.
do_install:append:schneios:qemuarm64() {
    config="${D}${sysconfdir}/xdg/weston/weston.ini"
    sed -i '/^\[core\]$/a renderer=pixman' "$config"
    cat >> "$config" <<'EOF'

[shell]
startup-animation=none
close-animation=none
EOF
}

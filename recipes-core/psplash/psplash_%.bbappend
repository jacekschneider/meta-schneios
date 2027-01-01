FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SPLASH_IMAGES:schneios = "file://schneios-logo.png;outsuffix=default"

do_configure:prepend:schneios() {
    sed -i \
        -e 's/^#define PSPLASH_BACKGROUND_COLOR .*/#define PSPLASH_BACKGROUND_COLOR 0x07,0x12,0x1d/' \
        -e 's/^#define PSPLASH_TEXT_COLOR .*/#define PSPLASH_TEXT_COLOR 0xf4,0xf8,0xff/' \
        -e 's/^#define PSPLASH_BAR_COLOR .*/#define PSPLASH_BAR_COLOR 0x00,0xd9,0xff/' \
        -e 's/^#define PSPLASH_BAR_BACKGROUND_COLOR .*/#define PSPLASH_BAR_BACKGROUND_COLOR 0x0e,0x26,0x35/' \
        "${S}/psplash-colors.h"
}

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# bluetoothctl and the other shell-based tools need line editing. Build them
# against libedit (BSD-3-Clause) instead of GNU readline (GPL-3.0-or-later).
SRC_URI:append = " \
    file://0001-build-link-the-readline-tools-with-READLINE_LIBS.patch \
    file://0002-shared-shell-include-readline-through-readline-compa.patch \
    file://0003-build-add-with-libedit.patch \
    file://0004-shared-shell-read-piped-commands-with-libedit.patch \
    file://0005-shared-shell-keep-the-prompt-escape-sequences-with-l.patch \
    file://0006-shared-shell-redraw-the-line-as-readline-does-with-l.patch \
"

# "readline" is the name oe-core gives the bluez option that builds
# bluetoothctl. It stays enabled, but depends on libedit instead, so bluez
# does not pull GNU readline in. This replaces oe-core's definition:
# compare it with bluez5.inc on every bluez upgrade.
PACKAGECONFIG[readline] = "--enable-client --with-libedit,--disable-client,libedit"

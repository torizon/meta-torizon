FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# bluetoothctl (bluez5) saves the typed line with rl_copy_text() whenever it
# prints a message; without this fix every such message drops the last typed
# character, so Enter runs a different command. bluez5 carries no workaround
# for it: keep this patch until libedit fixes rl_copy_text() upstream.
SRC_URI:append = " file://0001-readline-copy-the-whole-range-in-rl_copy_text.patch"

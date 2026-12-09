FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"

SRC_URI += " \
    file://zshenv \
    file://zprofile \
    file://zshrc \
"

# meta-oe builds zsh with --disable-dynamic, so only the modules marked
# "either" are linked in and every "dynamic" one is dropped. Link zsh/regex
# in statically: the =~ operator needs it, and so does the zsh completion
# that cobra-based CLIs generate ("docker completion zsh").
do_configure:append() {
    sed -i -e 's|^\(name=zsh/regex .*\)link=no auto=yes load=no|\1link=static auto=yes load=no|' \
        ${B}/config.modules
    grep -q '^name=zsh/regex .*link=static' ${B}/config.modules
}

do_install:append() {
    install -d ${D}${sysconfdir}
    install -m 0644 ${UNPACKDIR}/zshenv ${D}${sysconfdir}/zshenv
    install -m 0644 ${UNPACKDIR}/zprofile ${D}${sysconfdir}/zprofile
    install -m 0644 ${UNPACKDIR}/zshrc ${D}${sysconfdir}/zshrc
}

CONFFILES:${PN} += " \
    ${sysconfdir}/zshenv \
    ${sysconfdir}/zprofile \
    ${sysconfdir}/zshrc \
"

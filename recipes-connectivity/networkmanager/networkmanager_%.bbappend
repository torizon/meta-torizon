FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"

SRC_URI += "\
    file://0001-85-nm-unmanaged.rules-do-not-manage-docker-bridges.patch \
    file://toradex-nmconnection.conf \
    file://network.nmconnection.in \
    file://99-disable-uap.conf \
"

# nmcli's interactive mode: libedit instead of readline (GPL-3.0-or-later)
PACKAGECONFIG:remove = "readline"
PACKAGECONFIG:append = " libedit"

PACKAGECONFIG:remove = "dnsmasq"

# The ifupdown plugin (Debian /etc/network/interfaces) is not used in Torizon
# OS, and it makes the daemon depend on bash (GPL-3.0-or-later)
PACKAGECONFIG:remove = "ifupdown"

PACKAGECONFIG:append = " modemmanager ppp"

NET_NAME = "ethernet"
NET_NUMS = "0 1"

do_install:append() {
    install -m 0600 ${UNPACKDIR}/toradex-nmconnection.conf ${D}${nonarch_libdir}/NetworkManager/conf.d

    for netnum in ${NET_NUMS}; do
        sed -e "s/@NET_NAME@/${NET_NAME}/g" -e "s/@NET_NUM@/$netnum/g" \
            ${UNPACKDIR}/network.nmconnection.in \
            >  ${D}${sysconfdir}/NetworkManager/system-connections/network"$netnum".nmconnection
    done

    chmod 0600 ${D}${sysconfdir}/NetworkManager/system-connections/network?.nmconnection

    install -m 0600 ${UNPACKDIR}/99-disable-uap.conf ${D}${sysconfdir}/NetworkManager/conf.d/99-disable-uap.conf
}

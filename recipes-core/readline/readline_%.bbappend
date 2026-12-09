# /etc/inputrc is shipped by base-files, so its key bindings are kept
# on images without readline (GPL-3.0-or-later)
do_install:append () {
	rm -f ${D}${sysconfdir}/inputrc
}
CONFFILES:${PN}:remove = "${sysconfdir}/inputrc"

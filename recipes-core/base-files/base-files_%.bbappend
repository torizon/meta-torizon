FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"

hostname = ""

# This deviates a bit from what OE-core is doing. Especially we want the full
# distro version (with date) in /etc/issue. From what I understand the filtering
# has been mainly done to avoid inconsistency, but since we anyway rebuild
# base-files (e.g. due to build number) it shoud not matter much for us.
do_install_basefilesissue () {
	install -m 644 ${S}/issue*  ${D}${sysconfdir}
	printf "${DISTRO_NAME} " >> ${D}${sysconfdir}/issue
	printf "${DISTRO_NAME} " >> ${D}${sysconfdir}/issue.net
	printf "%s \\\n \\\l\n\n" "${DISTRO_VERSION}" >> ${D}${sysconfdir}/issue
	printf "%s %%h\n\n" "${DISTRO_VERSION}" >> ${D}${sysconfdir}/issue.net
}

# Shipped here rather than by readline, which may not be in the image:
# programs using readline or libedit read /etc/inputrc (Home/End/Delete key
# bindings). zsh does not: /etc/zshrc sets the same bindings.
SRC_URI:append = " file://inputrc"
do_install:append () {
	install -m 0644 ${UNPACKDIR}/inputrc ${D}${sysconfdir}/inputrc
}
CONFFILES:${PN} += "${sysconfdir}/inputrc"

# Login shells are zsh, which does not read ~/.bashrc, and /etc/profile
# already sets the umask, so do not give new users a .bashrc. ~/.profile
# only sources ~/.bashrc if it exists.
do_install:append () {
	rm -f ${D}${sysconfdir}/skel/.bashrc
}

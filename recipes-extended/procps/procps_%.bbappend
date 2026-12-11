# sysctl de durcissement ajoutes a /etc/sysctl.conf : sysvinit (init de
# Poky) l'applique au demarrage, systemd le lit par le lien que procps
# pose dans /etc/sysctl.d.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://hardening-sysctl.conf"

do_install:append() {
    cat ${UNPACKDIR}/hardening-sysctl.conf >> ${D}${sysconfdir}/sysctl.conf
}

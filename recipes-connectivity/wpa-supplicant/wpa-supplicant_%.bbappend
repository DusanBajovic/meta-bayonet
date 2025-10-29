FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += "file://0001-Changed-wpa_supplicant.service-file-to-automaticaly-.patch \
            file://0001-Added-service-restart-after-failure-and-refresh-ever.patch \
            file://0001-Changed-wpa_supplicant-service-and-add-wpa_cli-servi.patch \
            file://wpa_cli.sh \
            file://0001-Fixed-call-directory-for-wpa_cli.patch \
            "

do_install:append() {
    	install -d ${D}${sysconfdir}
    	install -m 755 ${WORKDIR}/wpa_cli.sh ${D}${sysconfdir}/wpa_cli.sh

    	if ${@bb.utils.contains('DISTRO_FEATURES','systemd','true','false',d)}; then
		install -d ${D}/${systemd_system_unitdir}
		install -m 644 ${S}/wpa_supplicant/systemd/wpa_cli.service.in ${D}/${systemd_system_unitdir}/wpa_cli.service
	fi
}


SYSTEMD_SERVICE:${PN} += "wpa_cli.service"
SYSTEMD_AUTO_ENABLE = "enable"

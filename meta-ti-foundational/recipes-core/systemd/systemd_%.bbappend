FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

#SRC_URI:remove = " \
#    file://15-eth.network \
#    file://10-eth.network \
#"

SRC_URI:append = " \
    file://15-tap0.netdev \
    file://20-eth0.network \
    file://25-tap0.network \
    file://bridge.conf \ 
"

do_install:append() {
    install -d ${D}${base_libdir}
    install -d ${D}${sysconfdir}/modules-load.d

    install -m 0644 ${WORKDIR}/sources/bridge.conf ${D}${sysconfdir}/modules-load.d/
    install -m 0644 ${WORKDIR}/sources/15-tap0.netdev ${D}${sysconfdir}/systemd/network/
    install -m 0644 ${WORKDIR}/sources/20-eth0.network ${D}${sysconfdir}/systemd/network/
    install -m 0644 ${WORKDIR}/sources/25-tap0.network ${D}${sysconfdir}/systemd/network/

    rm ${D}${sysconfdir}/systemd/network/10-eth.network
    rm ${D}${sysconfdir}/systemd/network/15-eth.network
}

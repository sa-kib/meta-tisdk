SRCREV:tie-jailhouse:bsp-ti-6_12 = "4a12c17581ddaf452fbe31b051be0ebe22d74d7d"

PR:append = "_tisdk_5"
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-6.12:"

SRC_URI:append:am69-sk = " \
    file://k3-am69-sk-xen.dts \
"
do_compile:append:am69-sk() {
    dtc -I dts -O dtb -o ${B}/k3-am69-sk-xen.dtb ${WORKDIR}/k3-am69-sk-xen.dts
}

do_install:append:am69-sk() {
    install -d ${D}/boot/dtb/ti
    install -m 0644 ${B}/k3-am69-sk-xen.dtb ${D}/boot/dtb/ti/k3-am69-sk-xen.dtb
}


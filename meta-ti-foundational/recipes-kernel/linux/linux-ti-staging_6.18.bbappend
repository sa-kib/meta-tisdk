SRCREV:tie-jailhouse:bsp-ti-6_18 = "7bb6651c0bbf2ce187074c6e0dfc972a818da12e"

PR:append = "_tisdk_0"

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-6.18:"

#FIXME: drop this out of tree dtb compilation
DEPENDS += "dtc-native"

SRC_URI:append:am69-sk = " \
    file://k3-am69-sk-xen.dts \
"
do_compile:append:am69-sk() {
    dtc -I dts -O dtb -o ${B}/k3-am69-sk-xen.dtb ${WORKDIR}/sources/k3-am69-sk-xen.dts
}

do_install:append:am69-sk() {
    install -d ${D}/boot/dtb/ti
    install -m 0644 ${B}/k3-am69-sk-xen.dtb ${D}/boot/dtb/ti/k3-am69-sk-xen.dtb
}

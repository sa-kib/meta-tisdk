SUMMARY = "Prebuilt DomU/DomD/crosvm binaries installed"
DESCRIPTION = "Installs prebuilt binary blobs on the target rootfs."
LICENSE = "CLOSED"

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
DEPENDS += "dtc-native"
RDEPENDS:${PN} += "kernel-image-image"

SRC_URI = " \
    file://domu.cfg \
    file://domU1-rootfs.cpio.gz;unpack=0 \
    file://domU.dts \
    file://crosvm \
    file://run_dm.sh \
"

S = "${WORKDIR}"

# These binaries are architecture-specific prebuilts, don't let Yocto
# try to treat them as host/native or re-check the arch.
INHIBIT_DEFAULT_DEPS         = "1"
INHIBIT_PACKAGE_STRIP        = "1"
INHIBIT_PACKAGE_DEBUG_SPLIT  = "1"
INHIBIT_SYSROOT_STRIP        = "1"

# No configure / compile stages
do_configure[noexec] = "1"

do_compile() {
    dtc -I dts -O dtb -o ${WORKDIR}/domU.dtb ${WORKDIR}/domU.dts
}

do_install() {
    install -d ${D}/cvmdemo
    install -m 0644 ${WORKDIR}/domu.cfg ${D}/cvmdemo/domu.cfg
    install -m 0644 ${WORKDIR}/domU1-rootfs.cpio.gz ${D}/cvmdemo/domU1-rootfs.cpio.gz
    install -m 0644 ${WORKDIR}/domU.dtb ${D}/cvmdemo/domU.dtb
    install -m 0755 ${WORKDIR}/crosvm ${D}/cvmdemo/crosvm
    install -m 0755 ${WORKDIR}/run_dm.sh ${D}/cvmdemo/run_dm.sh
}

FILES:${PN} = "/cvmdemo"

# Prebuilt binaries: skip QA checks that assume we built them ourselves
INSANE_SKIP:${PN} += "ldflags already-stripped file-rdeps arch staticdev"


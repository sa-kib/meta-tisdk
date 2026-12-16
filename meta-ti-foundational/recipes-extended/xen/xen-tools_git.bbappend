#SRCREV = "0dba024b4a7f251b2682d1ce966f0c5f9d18ec91" <- stable-4.22
SRCREV = "8c82e2006c1d29990301adcb6e80e83c17ac1c17"
#XEN_REL = "4.22.1"
XEN_REL = "4.23"
#XEN_BRANCH = "stable-4.22"
XEN_BRANCH = "master"
# already applied in v4.22
SRC_URI:remove = "file://0001-python-pygrub-pass-DISTUTILS-xen-4.18.patch"

RDEPENDS:${PN}:append = "\
	${PN}-libxenmanage \
	"

PACKAGES:append = " \
	${PN}-libxenmanage \
	${PN}-libxenmanage-dev \
	"
FILES:${PN}-staticdev += "\
	${libdir}/libxenmanage.a \
	"
FILES:${PN}-libxenmanage = "${libdir}/libxenmanage.so.*"
FILES:${PN}-libxenmanage-dev = " \
	${libdir}/libxenmanage.so \
	${libdir}/pkgconfig/xenmanage.pc \
	${datadir}/pkgconfig/xenmanage.pc \
	"

FILES:${PN}-test += "\
	${libdir}/xen/tests/test-xenstore \
	${libdir}/xen/tests/test-rangeset \
	${libdir}/xen/tests/test-resource \
	${libdir}/xen/tests/test-domid \
	${libdir}/xen/tests/test-paging-mempool \
	${libdir}/xen/tests/test_vpci \
	${libdir}/xen/tests/test-pdx-offset \
	${libdir}/xen/tests/test-pdx-mask \
	${libdir}/xen/tests/test-numa \
	${libdir}/xen/tests/test-mem-claim \
	"

FILES:${PN}-xen-watchdog += "\
	${systemd_unitdir}/system-sleep/xen-watchdog-sleep.sh \
	"

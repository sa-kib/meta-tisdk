#SRCREV = "0dba024b4a7f251b2682d1ce966f0c5f9d18ec91" <- stable-4.22
SRCREV = "8c82e2006c1d29990301adcb6e80e83c17ac1c17"
#XEN_REL = "4.22.1"
XEN_REL = "4.23"
#XEN_BRANCH = "stable-4.22"
XEN_BRANCH = "master"

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://xen_extra_ops.cfg"

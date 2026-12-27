SUMMARY = "Minimal PocketBeagle2 image with hello"
LICENSE = "MIT"

inherit core-image

IMAGE_INSTALL = "packagegroup-core-boot hello ${CORE_IMAGE_EXTRA_INSTALL}"

# SSH server (root logs in with no password, see devlogin in kas/pocketbeagle2.yml)
IMAGE_FEATURES += "ssh-server-dropbear"

# USB network adapter (pulls in the gadget modules it depends on)
IMAGE_INSTALL += "kernel-module-g-ether"

# Containers. ca-certificates and chrony (clock) are needed for "podman pull".
IMAGE_INSTALL += "podman ca-certificates chrony"

# Modules that bridge networking needs; the kernel options are =m.
IMAGE_INSTALL += " \
    kernel-module-veth \
    kernel-module-bridge \
    kernel-module-br-netfilter \
    kernel-module-nf-conntrack \
    kernel-module-nf-nat \
    kernel-module-ip-tables \
    kernel-module-iptable-filter \
    kernel-module-iptable-nat \
    kernel-module-ip6-tables \
    kernel-module-ip6table-filter \
    kernel-module-ip6table-nat \
    kernel-module-xt-addrtype \
    kernel-module-xt-comment \
    kernel-module-xt-conntrack \
    kernel-module-xt-mark \
    kernel-module-xt-masquerade \
    kernel-module-xt-multiport \
    kernel-module-xt-nat \
    kernel-module-xt-tcpudp \
"

# Room for container images, in KB (needs a 4 GB or larger SD card)
IMAGE_ROOTFS_EXTRA_SPACE = "2000000"

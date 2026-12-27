SUMMARY = "Minimal PocketBeagle2 image with hello"
LICENSE = "MIT"

inherit core-image

IMAGE_INSTALL = "packagegroup-core-boot hello ${CORE_IMAGE_EXTRA_INSTALL}"

# USB network adapter (pulls in the gadget modules it depends on)
IMAGE_INSTALL += "kernel-module-g-ether"

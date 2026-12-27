FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://10-hello.conf"

do_install:append() {
    # The layer defaults to vfs, which copies every image layer
    sed -i 's/^driver = "vfs"/driver = "overlay"/' ${D}${sysconfdir}/containers/storage.conf
    install -d ${D}${sysconfdir}/containers/containers.conf.d
    install -m 0644 ${UNPACKDIR}/10-hello.conf ${D}${sysconfdir}/containers/containers.conf.d/
    # Podman does not create image_copy_tmp_dir itself
    install -d ${D}${localstatedir}/lib/containers/tmp
}

FILES:${PN} += "${localstatedir}/lib/containers/tmp"

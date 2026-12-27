SUMMARY = "Minimal hello world in Rust"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

inherit cargo

# Ensure the application is packaged as a normal user command.
bindir = "/usr/bin"
FILES:${PN} += "${bindir}/hello"

SRC_URI = " \
    file://Cargo.toml \
    file://Cargo.lock \
    file://src/main.rs \
"

S = "${UNPACKDIR}"

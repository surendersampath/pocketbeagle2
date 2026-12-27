# Bring up the USB gadget network at boot. The PC on the other end of the cable
# (192.168.7.1) is the gateway and DNS server.
do_install:append() {
    sed -i \
        -e '/^iface usb0 inet static/i auto usb0' \
        -e '/^[[:space:]]*gateway 192\.168\.7\.1/a\	up echo "nameserver 192.168.7.1" > /etc/resolv.conf' \
        ${D}${sysconfdir}/network/interfaces
}

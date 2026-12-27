# USB Ethernet gadget: the board appears as a network adapter on the USB-C port.
KERNEL_MODULE_AUTOLOAD += "g_ether"
KERNEL_MODULE_PROBECONF += "g_ether"

# Without these, g_ether picks random MACs on every boot and the PC sees a new
# adapter each time. dev_addr is the board's end, host_addr the PC's end.
# They are locally administered and identical on every board using this image.
module_conf_g_ether = "options g_ether dev_addr=02:50:42:32:00:01 host_addr=02:50:42:32:00:02"

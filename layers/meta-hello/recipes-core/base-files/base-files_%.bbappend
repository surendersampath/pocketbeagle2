# Podman needs cgroup v2, which sysvinit does not mount by itself.
do_install:append() {
    echo "cgroup2 /sys/fs/cgroup cgroup2 nosuid,nodev,noexec 0 0" >> ${D}${sysconfdir}/fstab
}

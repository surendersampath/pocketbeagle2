# PocketBeagle2 hello world (Poky + kas)

Minimal Yocto project: Poky (`wrynose`, via bitbake + openembedded-core + meta-yocto), meta-ti `pocketbeagle2` machine, and one
layer (`meta-hello`) containing a `hello` program written in Rust and `hello-image`.

    pipx install kas
    kas build kas/pocketbeagle2.yml

Image: `build/deploy-ti/images/pocketbeagle2/hello-image-pocketbeagle2.rootfs.wic.xz`
Flash to an SD card (e.g. `xzcat ... | sudo dd of=/dev/sdX bs=4M conv=fsync`), boot, log in as `root`, run `hello`.

Run `kas` from the top of the repository: the layer and build paths are relative to it.

## Layout

    kas/                kas configuration and lock file
    layers/meta-hello/  this project's layer
    layers/*            other layers, cloned by kas
    downloads/          source downloads, created by the build
    sstate-cache/       shared state cache, created by the build
    build/              build output

## Flashing and console

    ./flash.sh /dev/sdX          # asks for confirmation, refuses non-removable disks
    picocom -b 115200 /dev/ttyACM0   # serial console (115200 8N1); log in as root, no password

## Reproducible builds

`kas/pocketbeagle2.lock.yml` pins every layer to an exact commit and is picked up automatically.
To update the layers: `kas dump --lock --inplace kas/pocketbeagle2.yml`.

## USB network

Connect the board's USB-C port to a PC and the board appears there as a network adapter.
The board is `192.168.7.2`; give the PC `192.168.7.1`. With NetworkManager, this also shares
the PC's internet connection and DNS with the board:

    nmcli connection add type ethernet ifname '*' con-name pocketbeagle2 \
        802-3-ethernet.mac-address 02:50:42:32:00:02 \
        ipv4.method shared ipv4.addresses 192.168.7.1/24

Then `ping 192.168.7.2` and `ssh root@192.168.7.2` (no password). This is a development login:
remove `devlogin` from `kas/pocketbeagle2.yml` before putting the board on a shared network.

The board makes new SSH host keys after each flash. If `ssh` then warns that the host
identification has changed, run `ssh-keygen -R 192.168.7.2` on the PC.

If the board reaches `192.168.7.1` but not the internet, check the PC's firewall
(Docker's forwarding rules can block it).

## Containers (Podman)

Podman runs as root only. The board has 512 MB of RAM, so keep containers small, and use an
SD card of 4 GB or more (the image reserves about 2 GB for container images).

    podman info                              # expect cgroup v2 and the overlay driver
    podman load -i image.tar                 # an arm64 image saved on the PC
    podman run --rm --network=none IMAGE     # no networking
    podman run --rm IMAGE                    # bridge networking

`podman pull` needs the USB network above with internet sharing, and a correct clock
(`chrony` sets it once the board is online; check with `date`).

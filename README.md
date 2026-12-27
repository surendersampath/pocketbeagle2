# PocketBeagle2 hello world (Poky + kas)

Minimal Yocto project: Poky (`wrynose`, via bitbake + openembedded-core + meta-yocto), meta-ti `pocketbeagle2` machine, and one
layer (`meta-hello`) containing a `hello` program written in Rust and `hello-image`.

    pipx install kas
    kas build kas.yml

Image: `build/deploy-ti/images/pocketbeagle2/hello-image-pocketbeagle2.rootfs.wic.xz`
Flash to an SD card (e.g. `xzcat ... | sudo dd of=/dev/sdX bs=4M conv=fsync`), boot, log in as `root`, run `hello`.

## Flashing and console

    ./flash.sh /dev/sdX          # asks for confirmation, refuses non-removable disks
    picocom -b 115200 /dev/ttyACM0   # serial console (115200 8N1); log in as root, no password

## Reproducible builds

`kas.lock.yml` pins every layer to an exact commit and is picked up automatically.
To update the layers: `kas dump --lock --inplace kas.yml`.

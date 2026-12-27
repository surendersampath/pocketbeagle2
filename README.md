# PocketBeagle2 hello world (Poky + kas)

Minimal Yocto project: Poky (`wrynose`, via bitbake + openembedded-core + meta-yocto), meta-ti `pocketbeagle2` machine, and one
layer (`meta-hello`) containing a `hello` program and `hello-image`.

    pipx install kas
    kas build kas.yml

Image: `build/deploy-ti/images/pocketbeagle2/hello-image-pocketbeagle2.rootfs.wic.xz`
Flash to an SD card (e.g. `xzcat ... | sudo dd of=/dev/sdX bs=4M conv=fsync`), boot, log in as `root`, run `hello`.

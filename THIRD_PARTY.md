# Third-party components

This repository contains **no binaries, no vendor firmware, no BIOS and no games**: only build recipes
and scripts. Everything below is downloaded from its own project at build time, under its own licence.

| Component | Licence |
|---|---|
| [Buildroot](https://buildroot.org) 2026.08.2 | GPL-2.0-or-later |
| [Linux](https://kernel.org) 6.12 | GPL-2.0 |
| [U-Boot](https://www.u-boot.org) 2024.10 | GPL-2.0-or-later |
| [RetroArch](https://github.com/libretro/RetroArch) 1.22.2 | GPL-3.0-or-later |

`board/m8s/linux.config` is derived from the Linux arm64 `defconfig` and follows the kernel's licence.

## libretro cores

Each core's licence is given in its own repository, which prevails over the summary in `package/*/*.mk`.
**Several cores do not allow commercial use**: Snes9x 2010, Genesis Plus GX, PicoDrive, FBNeo and
MAME 2003-Plus. An image built with this repository must therefore not be sold, nor preinstalled on a
device that is sold. Remove those cores from `configs/m8s_defconfig` if this matters to you.

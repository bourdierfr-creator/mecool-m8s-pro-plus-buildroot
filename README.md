# Mecool M8S Pro+ (Amlogic S905X): mainline Linux and RetroArch with Buildroot

*[Version française plus bas](#version-française)*

Turn a **Mecool M8S Pro+** Android TV box (Amlogic **S905X**, 2 GB RAM, 16 GB eMMC) into a small
retro-gaming console, running a system you build yourself:

- **Mainline Linux 6.12** and mainline U-Boot 2024.10, built with **Buildroot 2026.08.2**
- **RetroArch 1.22.2** directly on KMS/DRM (no X11), Mali-450 GPU through the open **Lima** driver
- HDMI 1080p60 with sound, USB gamepads, Ethernet, SSH and SFTP
- Boots from an **SD card**, or from the **eMMC** (optional installer, erases Android)
- About 15 seconds from reset to the login prompt; the system runs from RAM

This is a Buildroot *external tree* (`BR2_EXTERNAL`): recipes and scripts only, no binaries.

> **Warning.** You need to open the box and solder a serial console. The eMMC installer **permanently
> erases Android**. This was developed and tested on **one** box; other M8S variants use a different SoC
> or partition layout. Use at your own risk.

## Status

| | |
|---|---|
| HDMI video and sound, Ethernet, SSH/SFTP, USB gamepad, SD, eMMC boot | working |
| Built-in Wi-Fi (SDIO `02e7:9082`) | **not working**, no mainline driver found |
| Analog audio, Bluetooth, remote control in RetroArch | not tested |
| Hardware video decoding | not used |

All 15 cores build and are installed. Only Game Boy has really been played so far; feedback on the others is welcome.

| Systems | Core |
|---|---|
| NES | FCEUmm |
| SNES | Snes9x 2010 |
| Mega Drive, Master System | Genesis Plus GX |
| Mega CD, 32X | PicoDrive |
| Game Boy, Game Boy Color | Gambatte |
| Game Boy Advance | mGBA |
| PlayStation | PCSX ReARMed |
| Arcade, Neo Geo | FBNeo, MAME 2003-Plus |
| PC Engine | Beetle PCE Fast |
| Atari 2600 / Lynx | Stella 2014 / Handy |
| Neo Geo Pocket / WonderSwan | Beetle NGP / Beetle WonderSwan |
| Amstrad CPC | Caprice32 |

## 1. Build

On Linux or WSL2 (Ubuntu 24.04), inside the Linux filesystem, not `/mnt/c`:

```sh
sudo apt install -y build-essential git rsync bc cpio unzip file wget python3 perl patch \
                    uuid-dev libgnutls28-dev openssl openssh-client
git clone https://github.com/bourdierfr-creator/mecool-m8s-pro-plus-buildroot.git
cd mecool-m8s-pro-plus-buildroot
./build.sh
```

The script asks for the root password of the box. Only its SHA-512 hash is kept, in `~/.m8s`, outside
this repository. Your SSH public key is installed too (one is created, without a passphrase, if you have none).
If you run Buildroot by hand instead, the root password is `m8s`: change it.

Copy the content of `~/m8s-output/images/sd/` to the root of a FAT32 SD card. Games go in a `roms/` folder.

## 2. Serial console and first boot

Solder TX, RX and GND to the UART pads of the board (**3.3 V**, **115200 8N1**). On the tested box there is
no hidden button in the AV jack, so the console is needed once.

Hold **Space** while powering the box until the `gxl_p21x_v1#` prompt appears, then test the SD card
without changing anything:

```
mmcinfo; fatload mmc 0 0x1000000 u-boot.ext; go 0x1000000
```

If the system starts, make it permanent, from the same prompt:

```
setenv bootcmd 'if mmcinfo; then if fatload mmc 0 0x1000000 u-boot.ext; then go 0x1000000; fi; fi; run storeboot'
saveenv
```

The box now starts from the SD card when it is present, and Android otherwise.
To undo: `setenv bootcmd 'run storeboot'; saveenv`.

## 3. Back up the eMMC

Do this **before** installing to the eMMC, from the system on the SD card: it is the only copy of your
box's own data. Store the image on a USB drive with more than 16 GB free (not FAT32: files are limited to 4 GB):

```sh
mkdir -p /tmp/usb && mount /dev/sda1 /tmp/usb
dd if=/dev/mmcblk1 of=/tmp/usb/emmc.img bs=4M
dd if=/dev/mmcblk1boot0 of=/tmp/usb/boot0.img bs=1M
dd if=/dev/mmcblk1boot1 of=/tmp/usb/boot1.img bs=1M
sync; umount /tmp/usb
```

Check with `cat /proc/partitions` that `mmcblk1` really is the eMMC (it has `boot0` and `boot1`).
Keep this image private: it contains the box's keys and MAC address, and your Android data.

## 4. Install to the eMMC (optional, erases Android)

```sh
m8s-install-emmc          # checks and shows the plan, writes nothing to the eMMC
m8s-install-emmc --yes    # installs
```

| eMMC area | Result |
|---|---|
| Vendor bootloader, `reserved` (keys, MAC), `rsv`, `tee`, `crypt`, `misc` | kept |
| Vendor U-Boot environment | only `bootcmd` changes |
| `recovery`, `boot`, `cache`, `system` | zeroed |
| `logo` (0x28400000) | mainline U-Boot |
| 1024 to 1280 MiB | `M8SBOOT`, FAT32: kernel, DTB, root filesystem |
| 1280 MiB to the end | `M8SDATA`, ext4: games, settings, saves |

The vendor boot chain (BL2, BL31, BL32, U-Boot 2015) is still what starts first: this project does not
replace it. An SD card with the system always takes priority, so keep one as a rescue disk.

## Everyday use

- **Games:** copy them over SFTP (user `root`) to `/media/data/roms`; BIOS files go to `/media/data/retroarch/system`.
- **Back to the menu:** Start + Select.
- **Update an eMMC installation:** run `./build.sh`, then on the box `mount /dev/mmcblk1p1 /mnt`, copy `Image`,
  `rootfs.cpio.gz` and the `.dtb` from `images/sd/` to `/mnt`, then `cd /; umount /mnt; reboot`.
- After changing the kernel configuration, use `./build.sh linux`.

No games or BIOS files are provided. Use your own.

## Boot chain

```
vendor BL2/BL31/BL32 -> vendor U-Boot 2015 -> mainline U-Boot 2024.10 -> Linux 6.12 + initramfs -> RetroArch
                        (bootcmd)             (extlinux.conf)            (meson-gxl-s905x-p212.dtb)
```

Mainline U-Boot is chainloaded because the vendor `booti` (2015) loads recent kernels into a reserved memory area.

## Licence

MIT for the scripts and recipes, see [LICENSE](LICENSE). Third-party components: [THIRD_PARTY.md](THIRD_PARTY.md).
This project is not affiliated with Mecool or Amlogic. It was made with Claude (Anthropic).

---

# Version française

Transforme une box Android **Mecool M8S Pro+** (Amlogic **S905X**, 2 Go de RAM, 16 Go d'eMMC) en petite
console rétro, avec un système que tu compiles toi-même :

- **Linux 6.12 mainline** et U-Boot 2024.10 mainline, compilés avec **Buildroot 2026.08.2**
- **RetroArch 1.22.2** directement sur KMS/DRM (sans X11), GPU Mali-450 avec le pilote libre **Lima**
- HDMI 1080p60 avec le son, manettes USB, Ethernet, SSH et SFTP
- Démarrage sur **carte SD** ou sur l'**eMMC** (installeur facultatif, qui efface Android)
- Environ 15 secondes entre le reset et l'invite de connexion ; le système tourne en RAM

> **Attention.** Il faut ouvrir la box et souder une console série. L'installeur eMMC **efface définitivement
> Android**. Le projet a été développé et testé sur **une seule** box ; les autres variantes de M8S ont un SoC ou
> un partitionnement différent. À utiliser à tes risques.

## État

- **Fonctionne :** image et son HDMI, Ethernet, SSH/SFTP, manette USB, SD, démarrage sur l'eMMC.
- **Ne fonctionne pas :** le Wi-Fi intégré (SDIO `02e7:9082`), faute de pilote mainline.
- **Non testé :** audio analogique, Bluetooth, télécommande dans RetroArch.
- Les 15 cœurs se compilent et sont installés (liste dans le tableau plus haut), mais seule la Game Boy a
  vraiment été essayée. Les retours sur les autres sont bienvenus.

## 1. Compiler

Sous Linux ou WSL2 (Ubuntu 24.04), dans le système de fichiers Linux et pas sous `/mnt/c` : utilise les commandes
de la section [Build](#1-build). Le script demande le mot de passe root de la box. Seule son empreinte SHA-512 est
gardée, dans `~/.m8s`, hors du dépôt. Il installe aussi ta clé SSH publique (il en crée une, sans phrase de passe,
si tu n'en as pas). Si tu lances Buildroot à la main, le mot de passe root est `m8s` : change-le.

Copie ensuite le contenu de `~/m8s-output/images/sd/` à la racine d'une carte SD en FAT32. Les jeux vont dans un
dossier `roms/`.

## 2. Console série et premier démarrage

Soude TX, RX et GND sur les pastilles UART de la carte (**3,3 V**, **115200 8N1**). La box testée n'a pas de bouton
caché dans la prise AV : la console est donc nécessaire une fois.

Garde **Espace** enfoncé à la mise sous tension jusqu'à l'invite `gxl_p21x_v1#`, puis teste la SD sans rien modifier
avec la première commande de la section [2](#2-serial-console-and-first-boot). Si le système démarre, rends ce choix
permanent avec `setenv bootcmd` et `saveenv`, donnés au même endroit. La box démarre alors sur la SD si elle est
présente, et sous Android sinon. Pour annuler : `setenv bootcmd 'run storeboot'; saveenv`.

## 3. Sauvegarder l'eMMC

À faire **avant** d'installer sur l'eMMC, avec les commandes de la section [3](#3-back-up-the-emmc) : c'est la seule
copie des données propres à ta box. Vérifie avec `cat /proc/partitions` que `mmcblk1` est bien l'eMMC (elle a `boot0`
et `boot1`). Garde cette image pour toi : elle contient les clés et l'adresse MAC de la box, et tes données Android.

## 4. Installer sur l'eMMC (facultatif, efface Android)

`m8s-install-emmc` vérifie tout et affiche son plan sans rien écrire sur l'eMMC ; `m8s-install-emmc --yes` installe.
Le bootloader du constructeur et la zone `reserved` (clés, MAC) sont conservés, et seul `bootcmd` change dans
l'environnement U-Boot. Le détail des zones est dans le tableau de la section
[4](#4-install-to-the-emmc-optional-erases-android).

C'est toujours la chaîne de démarrage du constructeur (BL2, BL31, BL32, U-Boot 2015) qui se lance en premier : ce
projet ne la remplace pas. Une carte SD contenant le système reste prioritaire : gardes-en une comme secours.

## Au quotidien

- **Jeux :** en SFTP (utilisateur `root`) dans `/media/data/roms` ; les BIOS dans `/media/data/retroarch/system`.
- **Retour au menu :** Start + Select.
- **Mettre à jour une installation eMMC :** `./build.sh`, puis sur la box `mount /dev/mmcblk1p1 /mnt`, copie
  d'`Image`, `rootfs.cpio.gz` et du `.dtb` dans `/mnt`, puis `cd /; umount /mnt; reboot`.
- Après un changement de configuration du noyau : `./build.sh linux`.

Aucun jeu ni BIOS n'est fourni : utilise les tiens.

## Licence

MIT pour les scripts et les recettes. Composants tiers : [THIRD_PARTY.md](THIRD_PARTY.md). Plusieurs cœurs
interdisent l'usage commercial : ne vends pas de box équipée de cette image. Projet sans lien avec Mecool ni
Amlogic, réalisé avec Claude (Anthropic).

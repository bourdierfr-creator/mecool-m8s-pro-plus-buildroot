################################################################################
# retroarch
################################################################################
RETROARCH_VERSION = v1.22.2
RETROARCH_SITE = $(call github,libretro,RetroArch,$(RETROARCH_VERSION))
RETROARCH_LICENSE = GPL-3.0+
RETROARCH_DEPENDENCIES = host-pkgconf alsa-lib libdrm libegl libgles libgbm udev zlib

RETROARCH_CONF_OPTS = \
	--prefix=/usr \
	--disable-x11 --disable-wayland --disable-vulkan \
	--enable-kms --enable-egl --enable-opengles --disable-opengl1 --disable-opengles3 \
	--enable-alsa --disable-pulse --disable-oss \
	--enable-udev --enable-zlib \
	--disable-qt --disable-sdl --disable-sdl2 --disable-ffmpeg --disable-cg \
	--disable-discord --disable-update_cores --disable-update_assets

define RETROARCH_CONFIGURE_CMDS
	(cd $(@D); \
		$(TARGET_CONFIGURE_OPTS) \
		CROSS_COMPILE="$(TARGET_CROSS)" \
		PKG_CONF_PATH="$(PKG_CONFIG_HOST_BINARY)" \
		./configure $(RETROARCH_CONF_OPTS))
endef

define RETROARCH_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) CC="$(TARGET_CC)" CXX="$(TARGET_CXX)"
endef

define RETROARCH_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/retroarch $(TARGET_DIR)/usr/bin/retroarch
endef

$(eval $(generic-package))

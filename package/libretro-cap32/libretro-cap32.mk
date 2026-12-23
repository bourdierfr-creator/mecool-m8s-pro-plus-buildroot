################################################################################
# libretro-cap32
################################################################################
LIBRETRO_CAP32_VERSION = 06ad0da5d003ab8f2359300ebce4cf31d4c55b6e
LIBRETRO_CAP32_SITE = https://github.com/libretro/libretro-cap32.git
LIBRETRO_CAP32_SITE_METHOD = git
LIBRETRO_CAP32_GIT_SUBMODULES = YES
LIBRETRO_CAP32_LICENSE = GPL-2.0

define LIBRETRO_CAP32_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D)  platform=unix \
		CC="$(TARGET_CC)" CXX="$(TARGET_CXX)" AR="$(TARGET_AR)"
endef

define LIBRETRO_CAP32_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/cap32_libretro.so $(TARGET_DIR)/usr/lib/libretro/cap32_libretro.so
endef

$(eval $(generic-package))

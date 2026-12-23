################################################################################
# libretro-snes9x2010
################################################################################
LIBRETRO_SNES9X2010_VERSION = 82904a95e9bab2c3e63395e4b9ece8fdca8b785d
LIBRETRO_SNES9X2010_SITE = https://github.com/libretro/snes9x2010.git
LIBRETRO_SNES9X2010_SITE_METHOD = git
LIBRETRO_SNES9X2010_GIT_SUBMODULES = YES
LIBRETRO_SNES9X2010_LICENSE = Non-commercial

define LIBRETRO_SNES9X2010_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) -f Makefile.libretro platform=unix  \
		CC="$(TARGET_CC)" CXX="$(TARGET_CXX)" AR="$(TARGET_AR)"
endef

define LIBRETRO_SNES9X2010_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/snes9x2010_libretro.so $(TARGET_DIR)/usr/lib/libretro/snes9x2010_libretro.so
endef

$(eval $(generic-package))

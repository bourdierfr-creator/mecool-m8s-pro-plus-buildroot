################################################################################
# libretro-handy
################################################################################
LIBRETRO_HANDY_VERSION = bc55d462f0b2d6b073ea93dc552ebd73cec60fd1
LIBRETRO_HANDY_SITE = https://github.com/libretro/libretro-handy.git
LIBRETRO_HANDY_SITE_METHOD = git
LIBRETRO_HANDY_GIT_SUBMODULES = YES
LIBRETRO_HANDY_LICENSE = Zlib

define LIBRETRO_HANDY_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D)  platform=unix \
		CC="$(TARGET_CC)" CXX="$(TARGET_CXX)" AR="$(TARGET_AR)"
endef

define LIBRETRO_HANDY_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/handy_libretro.so $(TARGET_DIR)/usr/lib/libretro/handy_libretro.so
endef

$(eval $(generic-package))

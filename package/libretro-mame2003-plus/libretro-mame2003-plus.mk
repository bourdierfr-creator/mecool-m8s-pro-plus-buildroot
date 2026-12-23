################################################################################
# libretro-mame2003-plus
################################################################################
LIBRETRO_MAME2003_PLUS_VERSION = a4df20aee7e101304ee094c75a6fdf0c19782f65
LIBRETRO_MAME2003_PLUS_SITE = https://github.com/libretro/mame2003-plus-libretro.git
LIBRETRO_MAME2003_PLUS_SITE_METHOD = git
LIBRETRO_MAME2003_PLUS_GIT_SUBMODULES = YES
LIBRETRO_MAME2003_PLUS_LICENSE = MAME (non-commercial)

define LIBRETRO_MAME2003_PLUS_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D)  platform=unix \
		CC="$(TARGET_CC)" CXX="$(TARGET_CXX)" AR="$(TARGET_AR)"
endef

define LIBRETRO_MAME2003_PLUS_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/mame2003_plus_libretro.so $(TARGET_DIR)/usr/lib/libretro/mame2003_plus_libretro.so
endef

$(eval $(generic-package))

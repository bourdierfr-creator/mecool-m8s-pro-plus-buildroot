################################################################################
# libretro-ngp
################################################################################
LIBRETRO_NGP_VERSION = a50d5ac288a81f2104ddf43195a4efdd15c72227
LIBRETRO_NGP_SITE = https://github.com/libretro/beetle-ngp-libretro.git
LIBRETRO_NGP_SITE_METHOD = git
LIBRETRO_NGP_GIT_SUBMODULES = YES
LIBRETRO_NGP_LICENSE = GPL-2.0

define LIBRETRO_NGP_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D)  platform=unix \
		CC="$(TARGET_CC)" CXX="$(TARGET_CXX)" AR="$(TARGET_AR)"
endef

define LIBRETRO_NGP_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/mednafen_ngp_libretro.so $(TARGET_DIR)/usr/lib/libretro/mednafen_ngp_libretro.so
endef

$(eval $(generic-package))

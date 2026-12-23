################################################################################
# libretro-fbneo
################################################################################
LIBRETRO_FBNEO_VERSION = 9792e0b0f10e985299278fd772f3b4425b9ed8dd
LIBRETRO_FBNEO_SITE = https://github.com/libretro/FBNeo.git
LIBRETRO_FBNEO_SITE_METHOD = git
LIBRETRO_FBNEO_GIT_SUBMODULES = YES
LIBRETRO_FBNEO_LICENSE = Non-commercial

define LIBRETRO_FBNEO_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D)/src/burner/libretro platform=unix \
		CC="$(TARGET_CC)" CXX="$(TARGET_CXX)" AR="$(TARGET_AR)"
endef

define LIBRETRO_FBNEO_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/src/burner/libretro/fbneo_libretro.so $(TARGET_DIR)/usr/lib/libretro/fbneo_libretro.so
endef

$(eval $(generic-package))

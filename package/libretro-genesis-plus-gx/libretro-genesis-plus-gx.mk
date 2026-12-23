################################################################################
# libretro-genesis-plus-gx
################################################################################
LIBRETRO_GENESIS_PLUS_GX_VERSION = 51348f65738b0c75f4b8b4488fbc67645e3769af
LIBRETRO_GENESIS_PLUS_GX_SITE = https://github.com/libretro/Genesis-Plus-GX.git
LIBRETRO_GENESIS_PLUS_GX_SITE_METHOD = git
LIBRETRO_GENESIS_PLUS_GX_GIT_SUBMODULES = YES
LIBRETRO_GENESIS_PLUS_GX_LICENSE = Non-commercial

define LIBRETRO_GENESIS_PLUS_GX_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) -f Makefile.libretro platform=unix  \
		CC="$(TARGET_CC)" CXX="$(TARGET_CXX)" AR="$(TARGET_AR)"
endef

define LIBRETRO_GENESIS_PLUS_GX_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/genesis_plus_gx_libretro.so $(TARGET_DIR)/usr/lib/libretro/genesis_plus_gx_libretro.so
endef

$(eval $(generic-package))

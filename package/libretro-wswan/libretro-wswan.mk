################################################################################
# libretro-wswan
################################################################################
LIBRETRO_WSWAN_VERSION = 4b01295838ea89e3f1355bbe4cb5cf98aa6108cd
LIBRETRO_WSWAN_SITE = https://github.com/libretro/beetle-wswan-libretro.git
LIBRETRO_WSWAN_SITE_METHOD = git
LIBRETRO_WSWAN_GIT_SUBMODULES = YES
LIBRETRO_WSWAN_LICENSE = GPL-2.0

define LIBRETRO_WSWAN_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D)  platform=unix \
		CC="$(TARGET_CC)" CXX="$(TARGET_CXX)" AR="$(TARGET_AR)"
endef

define LIBRETRO_WSWAN_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/mednafen_wswan_libretro.so $(TARGET_DIR)/usr/lib/libretro/mednafen_wswan_libretro.so
endef

$(eval $(generic-package))

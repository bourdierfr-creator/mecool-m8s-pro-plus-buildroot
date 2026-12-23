################################################################################
# libretro-core-info
################################################################################
LIBRETRO_CORE_INFO_VERSION = eac3a2784d428444aa2bd472039b5c5540141af1
LIBRETRO_CORE_INFO_SITE = $(call github,libretro,libretro-core-info,$(LIBRETRO_CORE_INFO_VERSION))
LIBRETRO_CORE_INFO_LICENSE = MIT
LIBRETRO_CORE_INFO_CORES = fceumm snes9x2010 genesis_plus_gx gambatte mgba pcsx_rearmed mednafen_pce_fast stella2014 handy mednafen_ngp mednafen_wswan cap32 picodrive mame2003_plus fbneo

define LIBRETRO_CORE_INFO_INSTALL_TARGET_CMDS
	$(foreach c,$(LIBRETRO_CORE_INFO_CORES),\
		$(INSTALL) -D -m 0644 $(@D)/$(c)_libretro.info \
			$(TARGET_DIR)/usr/share/libretro/info/$(c)_libretro.info$(sep))
endef

$(eval $(generic-package))

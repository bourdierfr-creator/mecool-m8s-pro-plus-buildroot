################################################################################
# retroarch-joypad-autoconfig
################################################################################
RETROARCH_JOYPAD_AUTOCONFIG_VERSION = 0a675f2e98bd43d2eff088a2dd580797d3a8e89f
RETROARCH_JOYPAD_AUTOCONFIG_SITE = $(call github,libretro,retroarch-joypad-autoconfig,$(RETROARCH_JOYPAD_AUTOCONFIG_VERSION))
RETROARCH_JOYPAD_AUTOCONFIG_LICENSE = MIT

define RETROARCH_JOYPAD_AUTOCONFIG_INSTALL_TARGET_CMDS
	mkdir -p $(TARGET_DIR)/usr/share/retroarch/autoconfig/udev
	cp -r $(@D)/udev/. $(TARGET_DIR)/usr/share/retroarch/autoconfig/udev/
endef

$(eval $(generic-package))

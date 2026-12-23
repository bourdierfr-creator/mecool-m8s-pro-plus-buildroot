################################################################################
# libretro-mgba
################################################################################
LIBRETRO_MGBA_VERSION = 1cf9aba08f86ce07e855cb255bfc254c56e24cd8
LIBRETRO_MGBA_SITE = $(call github,libretro,mgba,$(LIBRETRO_MGBA_VERSION))
LIBRETRO_MGBA_LICENSE = MPL-2.0
LIBRETRO_MGBA_SUPPORTS_IN_SOURCE_BUILD = NO
LIBRETRO_MGBA_CONF_OPTS = -DBUILD_LIBRETRO=ON -DBUILD_QT=OFF -DBUILD_SDL=OFF \
	-DBUILD_SHARED=OFF -DBUILD_STATIC=OFF -DSKIP_LIBRARY=ON \
	-DUSE_FFMPEG=OFF -DUSE_ZLIB=OFF -DUSE_PNG=OFF -DUSE_LIBZIP=OFF \
	-DUSE_SQLITE3=OFF -DUSE_ELF=OFF -DUSE_LUA=OFF -DUSE_EDITLINE=OFF \
	-DUSE_DISCORD_RPC=OFF -DUSE_JSON_C=OFF -DUSE_LZMA=OFF -DUSE_EPOXY=OFF \
	-DBUILD_GL=OFF -DBUILD_GLES2=OFF -DBUILD_GLES3=OFF \
	-DUSE_DEBUGGERS=OFF -DUSE_GDB_STUB=OFF

define LIBRETRO_MGBA_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/buildroot-build/mgba_libretro.so \
		$(TARGET_DIR)/usr/lib/libretro/mgba_libretro.so
endef

$(eval $(cmake-package))

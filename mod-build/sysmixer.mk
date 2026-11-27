######################################
#
# sysmixer
#
######################################

# Buildroot recipe for mod-plugin-builder and the MOD Cloud Builder
# (builder.mod.audio/buildroot). Upload this file as is: the builder takes the
# bundle name from the file name. `make release` bumps the tag below.

SYSMIXER_VERSION = v0.1.2
SYSMIXER_SITE = https://github.com/stefdoerr/sysmixer.git
SYSMIXER_SITE_METHOD = git
SYSMIXER_GIT_SUBMODULES = y
SYSMIXER_BUNDLES = sysmixer.lv2

# needed for submodules support (dpf)
SYSMIXER_PRE_DOWNLOAD_HOOKS += MOD_PLUGIN_BUILDER_DOWNLOAD_WITH_SUBMODULES

SYSMIXER_TARGET_MAKE = $(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) $(MAKE) -C $(@D) PLUGIN_FORMATS=lv2

define SYSMIXER_BUILD_CMDS
	$(SYSMIXER_TARGET_MAKE)
endef

define SYSMIXER_INSTALL_TARGET_CMDS
	install -d $(TARGET_DIR)/usr/lib/lv2
	cp -rL $(@D)/bin/sysmixer.lv2 $(TARGET_DIR)/usr/lib/lv2/
endef

$(eval $(generic-package))

################################################################################
#
# android-headers (Halium 9.0 / API 28)
#
################################################################################

ANDROID_HEADERS_VERSION = 00543b4ff3f56a9f96be336df276365aef46f8a2
ANDROID_HEADERS_SITE = $(call github,Halium,android-headers,$(ANDROID_HEADERS_VERSION))
ANDROID_HEADERS_LICENSE = Apache-2.0
ANDROID_HEADERS_INSTALL_STAGING = YES
ANDROID_HEADERS_INSTALL_TARGET = NO

define ANDROID_HEADERS_INSTALL_STAGING_CMDS
	$(MAKE) -C $(@D) DESTDIR=$(STAGING_DIR) PREFIX=/usr install
endef

$(eval $(generic-package))

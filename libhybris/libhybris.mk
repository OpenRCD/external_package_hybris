################################################################################
#
# libhybris
#
################################################################################

LIBHYBRIS_VERSION = 7079712a42ea2754adf747e70c6cc75764c8596e
LIBHYBRIS_SITE = $(call github,libhybris,libhybris,$(LIBHYBRIS_VERSION))
LIBHYBRIS_SUBDIR = hybris
LIBHYBRIS_LICENSE = Apache-2.0
LIBHYBRIS_LICENSE_FILES = LICENSE
LIBHYBRIS_AUTORECONF = YES
LIBHYBRIS_INSTALL_STAGING = YES
LIBHYBRIS_DEPENDENCIES = android-headers host-pkgconf

ifeq ($(BR2_aarch64),y)
LIBHYBRIS_ARCH = arm64
else ifeq ($(BR2_arm),y)
LIBHYBRIS_ARCH = arm
else ifeq ($(BR2_x86_64),y)
LIBHYBRIS_ARCH = x86-64
else ifeq ($(BR2_i386),y)
LIBHYBRIS_ARCH = x86
endif

LIBHYBRIS_CONF_OPTS = \
	--enable-arch=$(LIBHYBRIS_ARCH) \
	--with-android-headers=$(STAGING_DIR)/usr/include/android \
	--with-default-egl-platform=fbdev \
	--with-default-hybris-ld-library-path=/vendor/lib64:/vendor/lib64/egl:/vendor/lib64/hw:/system/lib64:/system/lib64/vndk-sp-28:/system/lib64/vndk-28:/system/lib64/egl \
	--enable-property-cache

ifeq ($(BR2_PACKAGE_WAYLAND),y)
LIBHYBRIS_DEPENDENCIES += wayland host-wayland
LIBHYBRIS_CONF_OPTS += --enable-wayland
else
LIBHYBRIS_CONF_OPTS += --disable-wayland
endif

# GCC 14+ treats legacy C implicit declarations/pointer mismatches as errors in Android linker code
LIBHYBRIS_CONF_ENV = \
	CFLAGS="$(TARGET_CFLAGS) -Wno-error -Wno-incompatible-pointer-types -Wno-implicit-function-declaration -Wno-int-conversion" \
	CXXFLAGS="$(TARGET_CXXFLAGS) -Wno-error"

$(eval $(autotools-package))

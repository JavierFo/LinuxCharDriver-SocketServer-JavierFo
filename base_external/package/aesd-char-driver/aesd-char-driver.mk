# This must match the commit hash of your assignments-3-and-later repo
AESD_CHAR_DRIVER_VERSION = b0f03026dd61b6c99be23a099bd82fd6c2bd9e9f
AESD_CHAR_DRIVER_SITE = git@github.com:cu-ecen-aeld/assignments-3-and-later-JavierFo.git
AESD_CHAR_DRIVER_SITE_METHOD = git
AESD_CHAR_DRIVER_GIT_SUBMODULES = YES

# The kernel module is located in this subdirectory
AESD_CHAR_DRIVER_MODULE_SUBDIRS = aesd-char-driver

$(eval $(kernel-module))
$(eval $(generic-package))

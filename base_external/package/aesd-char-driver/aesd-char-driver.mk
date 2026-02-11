# This must match the commit hash of your assignments-3-and-later repo
AESD_CHAR_DRIVER_VERSION = d06a7d7e6815f45ce43e65a0548ff1c00775cbfb
AESD_CHAR_DRIVER_SITE = git@github.com:cu-ecen-aeld/assignments-3-and-later-JavierFo.git
AESD_CHAR_DRIVER_SITE_METHOD = git
AESD_CHAR_DRIVER_GIT_SUBMODULES = YES

# The kernel module is located in this subdirectory
AESD_CHAR_DRIVER_MODULE_SUBDIRS = aesd-char-driver

$(eval $(kernel-module))
$(eval $(generic-package))

##############################################################
#
# LDD
#
##############################################################
LDD_VERSION = 07531617306e75e6731286b77fd057be4bd2eb8d
LDD_SITE = git@github.com:cu-ecen-aeld/assignment-7-JavierFo.git
LDD_SITE_METHOD = git
LDD_GIT_SUBMODULES = YES

LDD_MODULE_SUBDIRS = misc-modules scull
#LDD_MODULE_MAKE_OPTS = KVERSION=$(LINUX_VERSION_PROBED)

$(eval $(kernel-module))
$(eval $(generic-package))

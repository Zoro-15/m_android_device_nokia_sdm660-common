# Mainline (Linux 6.18) product definitions for Nokia sdm660-common.
MAINLINE_PATH := device/nokia/sdm660-common/mainline

# Debuggability: open debugfs, bounded rotated logcat, and hung-task visibility.
ifeq ($(TARGET_PL2_KERNEL_DEBUG),true)
PRODUCT_SET_DEBUGFS_RESTRICTIONS := false

PRODUCT_COPY_FILES += \
    $(MAINLINE_PATH)/init/zz-pl2-debug.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/zz-pl2-debug.rc

PRODUCT_PACKAGES_DEBUG += \
    strace \
    tcpdump \
    tinymix \
    tinyplay \
    tinycap
endif

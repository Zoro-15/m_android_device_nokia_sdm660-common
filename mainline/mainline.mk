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

# Enable L2 SAW AVS after boot completes (matches staging/main clk_cpu_osm_630).
PRODUCT_COPY_FILES += \
    $(MAINLINE_PATH)/init/zz-ack-saw.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/zz-ack-saw.rc

# Feed the hardware watchdog from userspace (matches CONFIG_QCOM_WDT=y).
PRODUCT_COPY_FILES += \
    $(MAINLINE_PATH)/init/zz-ack-watchdog.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/zz-ack-watchdog.rc

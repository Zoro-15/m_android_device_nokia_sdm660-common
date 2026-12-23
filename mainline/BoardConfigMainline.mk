# Mainline (Linux 6.18) board configuration for Nokia sdm660-common.
# Aligned with staging/main of android_kernel_nokia_sdm630-mainline.
# Enabled when TARGET_KERNEL_MAINLINE := true is set in device.mk
# before inheriting common.mk.

ifeq ($(TARGET_KERNEL_MAINLINE),true)

TARGET_PL2_PERMISSIVE ?= true
TARGET_PL2_KERNEL_DEBUG ?= true

# Keep BoardConfigCommon's TARGET_KERNEL_SOURCE (kernel/nokia/sdm660) and
# TARGET_KERNEL_CONFIG for generated_kernel_headers so 4.19 CAF userspace HALs
# (bootctrl, camera, display) get compatible UAPI headers (scsi/ufs/ioctl.h,
# CONFIG_64BIT-guarded asm/sigcontext.h, matching msmb_isp.h/videodev2.h).
# The shipped boot.img still uses the prebuilt 6.18 Image.gz-dtb.
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb
TARGET_KERNEL_CLANG_AUTOFDO_PROFILE := none
TARGET_FORCE_PREBUILT_KERNEL ?= true

# Nokia LK (aboot) requires Boot Header v0 and caps Image.gz-dtb at ~16 MiB
# (kernel_offset 0x8000 -> ramdisk_offset 0x01000000).
BOARD_MKBOOTIMG_ARGS += \
    --kernel_offset 0x00008000 \
    --ramdisk_offset 0x01000000 \
    --tags_offset 0x00000100

# Match staging/main kernel CI cmdline; qrtr.userspace_ns=1 is required so
# userspace qrtr-ns can bind QRTR_PORT_CTRL instead of hitting EADDRINUSE.
# Do NOT hardcode androidboot.force_normal_boot=1 here: staging/main 09e3ac67c
# appends it dynamically from skip_initramfs so recovery-as-boot still works.
BOARD_KERNEL_CMDLINE := androidboot.hardware=qcom
BOARD_KERNEL_CMDLINE += androidboot.boot_devices=soc/c0c4000.sdhci
BOARD_KERNEL_CMDLINE += androidboot.super_partition=system
BOARD_KERNEL_CMDLINE += androidboot.usbcontroller=a800000.dwc3
BOARD_KERNEL_CMDLINE += androidboot.configfs=true
BOARD_KERNEL_CMDLINE += swiotlb=2048 loop.max_part=7
BOARD_KERNEL_CMDLINE += qrtr.userspace_ns=1
BOARD_KERNEL_CMDLINE += firmware_class.path=/vendor/firmware/,/vendor/firmware_mnt/image,/vendor/bt_firmware/image

ifeq ($(TARGET_PL2_PERMISSIVE),true)
BOARD_KERNEL_CMDLINE += androidboot.selinux=permissive
endif

ifeq ($(TARGET_PL2_KERNEL_DEBUG),true)
BOARD_KERNEL_CMDLINE += printk.devkmsg=on log_buf_len=4M loglevel=4
BOARD_KERNEL_CMDLINE += panic=10 reboot=warm
else
BOARD_KERNEL_CMDLINE += loglevel=4
endif

# Replace product.prop so ro.bpf.kver_override is 6.18.0 instead of 5.10.239.
TARGET_PRODUCT_PROP := $(filter-out %/sdm660-common/product.prop,$(TARGET_PRODUCT_PROP))
TARGET_PRODUCT_PROP += $(PLATFORM_PATH)/mainline/product.prop

# Minimal 6.18 SELinux additions (safe while booting permissive or enforcing).
BOARD_VENDOR_SEPOLICY_DIRS += $(PLATFORM_PATH)/mainline/sepolicy

endif

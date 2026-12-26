#
# SPDX-FileCopyrightText: 2026 VAU7OS
# SPDX-License-Identifier: Apache-2.0
#

# VAU7OS System Properties
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.vau7os.version=3.0.0 \
    ro.vau7os.airgap=true \
    ro.vau7os.gps.hardware_disabled=true \
    config.disable_telephony=true \
    ro.setupwizard.ignore_sim_locale=true

# Multi-User enabled (hidden) for Concept 015 Decoy User 10 ("Fake Phone")
PRODUCT_SYSTEM_PROPERTIES += \
    fw.max_users=4 \
    fw.show_multiuserui=0

# Default Bootanimation is set in device/shift/otter/BoardConfig.mk via TARGET_BOOTANIMATION

# Runtime Resource Overlays (RRO)
PRODUCT_PACKAGES += \
    FrameworkResVau7Os \
    Launcher3ResVau7Os \
    SystemUIResVau7Os \
    SettingsResVau7Os \
    SettingsProviderResVau7Os

# Security Configurations, Init Services & Component Overrides
PRODUCT_COPY_FILES += \
    vendor/vau7os/configs/component-override.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/component-override.xml \
    vendor/vau7os/configs/privapp-permissions-vau7os.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-vau7os.xml \
    vendor/vau7os/configs/default-permissions-vau7os.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/default-permissions/default-permissions-vau7os.xml \
    vendor/vau7os/configs/default-permissions-kiwix.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/default-permissions/default-permissions-kiwix.xml \
    vendor/vau7os/configs/init.vau7os.rc:$(TARGET_COPY_OUT_PRODUCT)/etc/init/init.vau7os.rc \
    vendor/vau7os/configs/copy_assets.sh:$(TARGET_COPY_OUT_PRODUCT)/bin/copy_assets.sh \
    vendor/vau7os/prebuilts/anonymousplanet.org_en_all_2026-05.zim:$(TARGET_COPY_OUT_PRODUCT)/media/kiwix/anonymousplanet.org_en_all_2026-05.zim

# Bundled Offline Apps & Tools
include vendor/vau7os/apps/apps.mk

# Soong Namespaces
PRODUCT_SOONG_NAMESPACES += \
    hardware/qcom-caf/wlan \
    hardware/qcom-caf/wlan/qcwcn


#
# Copyright (C) 2022-2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from xiaomi sm8450-common
TARGET_HAS_UDFPS := true
$(call inherit-product, device/xiaomi/sm8450-common/common.mk)

# HyperOS Leica Camera (zeus-vendor.mk'dan ÖNCE: 60x camx ayarı öncelikli olsun)
$(call inherit-product, vendor/xiaomi/leicacamera-zeus/leicacamera.mk)

# Inherit from the proprietary version
$(call inherit-product, vendor/xiaomi/zeus/zeus-vendor.mk)

# Dolby Atmos
$(call inherit-product, hardware/dolby/dolby.mk)

# Ekran doygunluğu ve çözünürlük ayarları
PRODUCT_PACKAGES += \
    ZeusParts


# Varsayılan: orijinal Evolution X (Pixel Başlatıcı + Google Telefon/Kişiler)
# ZEUS_INFINITY=true -> Infinity başlatıcı + Axion Telefon/Rehber
# (Google uygulamalarını çıkarmak için vendor/gms'te TARGET_EXCLUDE_* desteği gerekir)
# Leica kamera, Dolby ve ZeusParts iki seçenekte de vardır.
ifeq ($(ZEUS_INFINITY),true)
# Google Telefon, Google Rehber ve Pixel Başlatıcı yerine Axion + Infinity
TARGET_EXCLUDE_GOOGLE_DIALER := true
TARGET_EXCLUDE_GOOGLE_CONTACTS := true
TARGET_EXCLUDE_PIXEL_LAUNCHER := true

# AxionOS Telefon ve Rehber
PRODUCT_PACKAGES += \
    AxionDialer \
    AxionContacts
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/axion/configs/com.android.dialer.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/axion_com.android.dialer.xml \
    $(LOCAL_PATH)/prebuilt/axion/configs/com.android.contacts.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/axion_com.android.contacts.xml \
    $(LOCAL_PATH)/prebuilt/axion/configs/privapp_whitelist_com.android.dialer.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/axion_privapp_whitelist_com.android.dialer.xml \
    $(LOCAL_PATH)/prebuilt/axion/configs/privapp_whitelist_com.android.dialer-ext.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/axion_privapp_whitelist_com.android.dialer-ext.xml \
    $(LOCAL_PATH)/prebuilt/axion/configs/privapp_whitelist_com.android.contacts.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/axion_privapp_whitelist_com.android.contacts.xml \
    $(LOCAL_PATH)/prebuilt/axion/configs/privapp_whitelist_com.android.contacts-ext.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/axion_privapp_whitelist_com.android.contacts-ext.xml \
    $(LOCAL_PATH)/prebuilt/axion/configs/preinstalled-packages-platform-telephony-product.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/axion_preinstalled-packages-platform-telephony-product.xml

# Infinity başlatıcı: son uygulamalar ve hareketler
PRODUCT_PACKAGES += \
    Launcher3QuickStep \
    InfinityRecentsOverlay
endif

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/audio/mixer_paths_waipio_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_taro/mixer_paths_waipio_mtp.xml \
    $(LOCAL_PATH)/audio/resourcemanager_waipio_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_taro/resourcemanager_waipio_mtp.xml \
    $(LOCAL_PATH)/audio/usecaseKvManager.xml:$(TARGET_COPY_OUT_VENDOR)/etc/usecaseKvManager.xml

# Overlay
PRODUCT_PACKAGES += \
    ApertureResZeus \
    FrameworksResZeus \
    LineageResZeus \
    NfcResZeus \
    SettingsProviderResZeus \
    SettingsResZeus \
    SystemUIResZeus \
    WifiResZeus

# Powershare
PRODUCT_PACKAGES += \
    vendor.lineage.powershare-service.default

# Sensors
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.sensor.barometer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_taro/android.hardware.sensor.barometer.xml \
    frameworks/native/data/etc/android.hardware.sensor.hifi_sensors.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/sku_taro/android.hardware.sensor.hifi_sensors.xml

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

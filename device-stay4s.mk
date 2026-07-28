# Stay4S-specific additions to device/nothing/asteroids/device.mk
# Scale-up GO 2026-07-28: AetherCore + Grok

# Include Stay4S version info
-include vendor/stay4s/version.mk

# Stay4S privileged apps
# NOTE: packages/apps/Grok and packages/apps/AetherCore must be present in the tree
# via local_manifest (GrokPhone-OS) or synced packages.
PRODUCT_PACKAGES += \
    AetherCore \
    Grok

# Stay4S init scripts
PRODUCT_PACKAGES += \
    stay4s.rc

# Stay4S privileged permissions
PRODUCT_COPY_FILES += \
    device/nothing/asteroids/configs/privapp-permissions-stay4s.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-stay4s.xml \
    device/nothing/asteroids/configs/privapp-permissions-grok.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-grok.xml

# Stay4S build properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.stay4s.version=$(STAY4S_VERSION) \
    ro.stay4s.codename=$(STAY4S_VERSION_CODENAME) \
    ro.stay4s.channel=$(STAY4S_VERSION_CHANNEL) \
    ro.stay4s.build_type=$(STAY4S_BUILD_TYPE) \
    ro.stay4s.release_tier=$(STAY4S_RELEASE_TIER) \
    ro.stay4s.grok.edition=true

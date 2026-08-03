# stay4s_grok_common.mk
#
# Standard Grok Edition common integration.
# Include this in your product makefiles for any Grok Edition build.

PRODUCT_PRODUCT_PROPERTIES += \
    ro.stay4s.grok.enabled=true \
    ro.grok.agent.sandboxed=true \
    ro.grok.agent.process=:agent \
    ro.grok.parallel.enabled=true \
    ro.grok.consent.model=explicit_only \
    ro.grok.partnership.required=true \
    ro.grok.logging.auditable=true \
    ro.grok.privacy.model=extreme \
    ro.grok.cloud.advisor=opt_in_explicit_only

# Grok app (PRODUCT_PACKAGES += Grok) is intentionally NOT referenced yet: there is no
# Soong module "Grok" in this tree (no Grok.apk + Android.bp module). A dangling package
# reference would emit an unknown-module warning and silently install nothing. Add the
# module here once the Grok APK lands (external app repo).

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/privapp-permissions-grok.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-grok.xml \
    $(LOCAL_PATH)/configs/default-permissions-grok.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/default-permissions/default-permissions-grok.xml

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/init/init.grok.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.grok.rc

# Note: SELinux is wired via BoardConfig.mk (BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/grok,
# grok/grok.te) plus grok rules merged into sepolicy/{vendor,private} context files.

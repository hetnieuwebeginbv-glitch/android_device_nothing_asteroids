# stay4s_grok_edition.mk
# Full Stay4S Grok Edition product definition — All 3 Pillars
#
# This is the official lunch target for the integrated GrokPhone build.

$(call inherit-product, device/nothing/asteroids/stay4s_asteroids.mk)

# Pull in the standard Grok integration (Pillar 1)
$(call inherit-product-if-exists, device/nothing/asteroids/stay4s_grok_common.mk)

PRODUCT_NAME := stay4s_grok_edition_asteroids
PRODUCT_MODEL := Stay4S Grok Edition (Asteroids)
PRODUCT_BRAND := Stay4S
PRODUCT_MANUFACTURER := Nothing

# === Pillar 1: Core Grok privileged system integration ===
# Grok app package deliberately not referenced until a "Grok" Soong module exists
# (see stay4s_grok_common.mk note).

PRODUCT_PRODUCT_PROPERTIES += \
    ro.stay4s.grok.enabled=true \
    ro.stay4s.grok.version=2.0 \
    ro.stay4s.grok.process=:agent \
    ro.grok.assistant=system

# === Pillar 2: Advanced Parallel Brain + Daily Guardian ===
PRODUCT_PRODUCT_PROPERTIES += \
    ro.stay4s.grok.parallel_brain=true \
    ro.stay4s.grok.guardian.daily=true \
    ro.stay4s.grok.genesis=true

# === Pillar 3: Own Software Layer foundations ===
PRODUCT_PRODUCT_PROPERTIES += \
    ro.stay4s.grok.launcher.default=true \
    ro.stay4s.grok.vault.enabled=true

# Genesis batch marker (for the sacred first 100)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.stay4s.grok.batch=001-100

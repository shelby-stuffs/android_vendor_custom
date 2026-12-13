ifeq ($(CUSTOM_VERSION_APPEND_TIME_OF_DAY),true)
    CUSTOM_BUILD_DATE := $(shell date -u +%Y%m%d_%H%M%S)
else
    CUSTOM_BUILD_DATE := $(shell date -u +%Y%m%d)
endif

CUSTOM_PLATFORM_VERSION := 17.2

CUSTOM_VERSION := $(CUSTOM_BUILD)-$(CUSTOM_PLATFORM_VERSION)-$(CUSTOM_BUILD_DATE)
CUSTOM_VERSION_PROP := seventeen

# PixelOS Platform Version
PRODUCT_PRODUCT_PROPERTIES += \
    ro.custom.build.date=$(CUSTOM_BUILD_DATE) \
    ro.custom.device=$(CUSTOM_BUILD) \
    ro.custom.version=PixelOS_$(CUSTOM_VERSION) \
    net.pixelos.version=$(CUSTOM_VERSION_PROP)

# Updater
ifeq ($(IS_OFFICIAL),true)
    PRODUCT_PRODUCT_PROPERTIES += \
        net.pixelos.build_type=ci
endif

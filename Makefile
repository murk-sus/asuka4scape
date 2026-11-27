THEOS ?= /opt/theos
LDID ?= ldid
TARGET := iphone:clang:latest:14.0
ARCHS := arm64

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME := asuka4scape
asuka4scape_FILES := $(wildcard src/*.m)
asuka4scape_RESOURCE_FILES := src/Info.plist
asuka4scape_FRAMEWORKS := UIKit Foundation IOKit IOSurface Metal
asuka4scape_CFLAGS := -fobjc-arc -O2 -Isrc -Wno-unused-variable -Wno-unused-function -Wno-deprecated-declarations
asuka4scape_LDFLAGS := -Wl,-platform_version,ios,14.0,14.0
asuka4scape_CODESIGN_FLAGS := -Ssrc/entitlements.plist

include $(THEOS)/makefiles/application.mk

.PHONY: ipa
ipa: all
	mkdir -p .theos/ipa/Payload
	rm -rf .theos/ipa/Payload/asuka4scape.app
	cp -a .theos/obj/debug/asuka4scape.app .theos/ipa/Payload/
	$(LDID) -Ssrc/entitlements.plist .theos/ipa/Payload/asuka4scape.app/asuka4scape || true
	cd .theos/ipa && rm -f ../../asuka4scape-unsigned.ipa && zip -qry ../../asuka4scape-unsigned.ipa Payload
	@ls -la ../../asuka4scape-unsigned.ipa 2>/dev/null || ls -la asuka4scape-unsigned.ipa
	@echo "=> asuka4scape-unsigned.ipa"

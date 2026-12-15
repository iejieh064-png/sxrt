ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:14.0
INSTALL_TARGET_PROCESSES = COD

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = sxrt
sxrt_FILES = k.mm CheatState.cpp
sxrt_CFLAGS = -fobjc-arc -I.
sxrt_CXXFLAGS = -std=c++17 -I.
sxrt_FRAMEWORKS = UIKit Foundation
sxrt_LDFLAGS = -lsubstrate

include $(THEOS_MAKE_PATH)/tweak.mk

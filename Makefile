TARGET := iphone:clang:latest:9.0
ARCHS = armv7 arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LockClock26

LockClock26_FILES = Tweak.xm
LockClock26_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk

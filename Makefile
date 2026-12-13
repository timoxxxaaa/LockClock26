TARGET := iphone:clang:latest:9.3
ARCHS = armv7

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LockClock26

LockClock26_FILES = Tweak.xm
LockClock26_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk

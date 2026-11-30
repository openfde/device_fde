#
# Copyright (C) 2026 The OpenFDE Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

# Inherit from fde device
$(call inherit-product, $(LOCAL_PATH)/../device.mk)

# FTG340 prebuilts are included only by this product target.
$(call inherit-product, $(LOCAL_PATH)/../../ftg340/prebuilts.mk)

PRODUCT_BRAND := fde
PRODUCT_DEVICE := fde_ftg340
PRODUCT_MANUFACTURER := fde
PRODUCT_NAME := openfde_fde_ftg340
PRODUCT_MODEL := OpenFDE FTG340 Device

# default is nosdcard, S/W button enabled in resource
DEVICE_PACKAGE_OVERLAYS := device/openfde/fde/overlay
PRODUCT_CHARACTERISTICS := tablet
